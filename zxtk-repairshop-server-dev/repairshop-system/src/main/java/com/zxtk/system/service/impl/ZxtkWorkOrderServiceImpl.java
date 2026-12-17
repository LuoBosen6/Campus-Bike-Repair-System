package com.zxtk.system.service.impl;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.domain.ZxtkWorkOrderLog;
import com.zxtk.system.mapper.ZxtkWorkOrderMapper;
import com.zxtk.system.service.IZxtkWorkOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;

@Service
public class ZxtkWorkOrderServiceImpl implements IZxtkWorkOrderService {
    /** zxtk_work_order.amount 为 DECIMAL(12,2)：10 位整数 + 2 位小数。 */
    private static final BigDecimal MAX_AMOUNT = new BigDecimal("9999999999.99");

    @Autowired
    private ZxtkWorkOrderMapper mapper;

    @Override
    @Transactional
    public ZxtkWorkOrder create(ZxtkWorkOrder order, Long userId) {
        if (userId == null) throw new ServiceException("未登录或登录已过期");
        if (!isOneOf(order.getType(), "1", "2", "3")) throw new ServiceException("工单类型不正确");
        if (!isOneOf(order.getFaultType(), "1", "2", "3", "4", "5", "6")) {
            throw new ServiceException("请选择故障类型");
        }
        if (StringUtils.isEmpty(order.getTitle())) throw new ServiceException("请填写工单标题");
        if (StringUtils.isEmpty(order.getDescription())) throw new ServiceException("请填写故障描述");
        if (!"2".equals(order.getType()) && StringUtils.isEmpty(order.getLocation())
                && StringUtils.isEmpty(order.getLocationDetail())) {
            throw new ServiceException("请选择故障位置");
        }
        if ("2".equals(order.getType()) && order.getAppointmentDate() == null) {
            throw new ServiceException("请选择预约日期");
        }
        validateFieldLengths(order);
        if (order.getAppointmentStartTime() != null && order.getAppointmentEndTime() != null
                && order.getAppointmentEndTime().isBefore(order.getAppointmentStartTime())) {
            throw new ServiceException("预约结束时间不能早于开始时间");
        }

        order.setId(null);
        order.setUserId(userId);
        order.setRepairmanId(null);
        order.setRepairOrder("0");
        order.setIsDelete(0);
        order.setWorkOrderNo(generateOrderNo(order.getType()));
        if (mapper.insert(order) != 1) throw new ServiceException("创建工单失败");
        addLog(order, null, "0", "创建工单", "1", userId, "用户提交工单");
        return mapper.selectById(order.getId());
    }

    @Override
    public ZxtkWorkOrder selectById(Long id) {
        ZxtkWorkOrder order = mapper.selectById(id);
        if (order == null) throw new ServiceException("工单不存在");
        return order;
    }

    @Override
    public ZxtkWorkOrder selectOwnedById(Long id, Long userId) {
        ZxtkWorkOrder order = selectById(id);
        if (userId == null || !userId.equals(order.getUserId())) throw new ServiceException("无权查看该工单");
        return order;
    }

    @Override
    public List<ZxtkWorkOrder> selectList(ZxtkWorkOrder query) {
        return mapper.selectList(query);
    }

    @Override
    public int update(ZxtkWorkOrder order) {
        if (order.getId() == null) throw new ServiceException("缺少工单ID");
        ZxtkWorkOrder current = selectById(order.getId());
        // 状态与金额只能由状态机流转（accept/arrive/complete/confirmPickup）写入。
        // 管理端直接改单若携带这两项，等同于绕过状态机二次改价，统一拒绝（H-06/AD-07）。
        boolean statusChanged = order.getRepairOrder() != null
                && !order.getRepairOrder().equals(current.getRepairOrder());
        boolean amountChanged = order.getTotalAmount() != null
                && order.getTotalAmount().compareTo(current.getTotalAmount() == null
                        ? BigDecimal.ZERO : current.getTotalAmount()) != 0;
        if (statusChanged || amountChanged) {
            throw new ServiceException("工单状态与金额需通过接单/完工/取车流程变更，不支持直接修改");
        }
        validateFieldLengths(order);
        if (order.getAppointmentStartTime() != null && order.getAppointmentEndTime() != null
                && order.getAppointmentEndTime().isBefore(order.getAppointmentStartTime())) {
            throw new ServiceException("预约结束时间不能早于开始时间");
        }
        order.setRepairOrder(null);
        order.setTotalAmount(null);
        order.setCompletedTime(null);
        return mapper.update(order);
    }

    @Override
    @Transactional
    public void cancel(Long id, Long userId) {
        ZxtkWorkOrder order = selectOwnedById(id, userId);
        if (!isOneOf(order.getRepairOrder(), "0", "1")) throw new ServiceException("当前状态不能取消");
        changeStatus(order, order.getRepairOrder(), "5", null, null, null, false,
                "取消工单", "1", userId, "用户取消工单");
    }

    @Override
    @Transactional
    public void accept(Long id, Long repairmanId) {
        ZxtkWorkOrder order = selectById(id);
        changeStatus(order, "0", "1", repairmanId, null, null, false,
                "接单", "2", repairmanId, "维修师傅接单");
    }

    @Override
    @Transactional
    public void arrive(Long id, Long repairmanId) {
        ZxtkWorkOrder order = requireAssigned(id, repairmanId);
        changeStatus(order, "1", "2", null, null, null, false,
                "确认到店", "2", repairmanId, "车辆已到店，开始维修");
    }

    @Override
    @Transactional
    public void completeRepair(Long id, Long repairmanId, String repairNote, BigDecimal totalAmount) {
        ZxtkWorkOrder order = requireAssigned(id, repairmanId);
        if (totalAmount == null || totalAmount.compareTo(BigDecimal.ZERO) < 0) {
            throw new ServiceException("维修金额不能小于0");
        }
        // 与 zxtk_work_order.amount DECIMAL(12,2) 对齐：最多 10 位整数 + 2 位小数，
        // 并统一保留 2 位，防止科学计数法/超限值写入污染收益统计（H5-10）。
        if (totalAmount.compareTo(MAX_AMOUNT) > 0) {
            throw new ServiceException("维修金额不能超过 " + MAX_AMOUNT.toPlainString());
        }
        if (totalAmount.scale() > 2) {
            totalAmount = totalAmount.setScale(2, java.math.RoundingMode.HALF_UP);
        }
        changeStatus(order, "2", "3", null, repairNote, totalAmount, false,
                "提交完工", "2", repairmanId, "维修完成，等待用户取车确认");
    }

    @Override
    @Transactional
    public void confirmPickup(Long id, Long userId) {
        ZxtkWorkOrder order = selectOwnedById(id, userId);
        changeStatus(order, "3", "4", null, null, null, true,
                "确认取车", "1", userId, "用户确认取车，工单完成");
    }

    @Override
    public int delete(Long id) {
        selectById(id);
        return mapper.softDelete(id);
    }

    @Override
    public List<ZxtkWorkOrderLog> selectLogs(Long id, Long userId) {
        ZxtkWorkOrder order = selectOwnedById(id, userId);
        return mapper.selectLogsByOrderNo(order.getWorkOrderNo());
    }

    @Override
    public List<Map<String, Object>> selectRevenueList(Map<String, Object> params) {
        return mapper.selectRevenueList(params);
    }

    @Override
    public Map<String, Object> selectRevenueSummary(Map<String, Object> params) {
        return mapper.selectRevenueSummary(params);
    }

    @Override
    public Map<String, Object> dashboard() {
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("stats", mapper.selectDashboardStats());
        result.put("trend", mapper.selectDailyTrend());
        result.put("faultDistribution", mapper.selectFaultDistribution());
        result.put("stationDistribution", mapper.selectStationDistribution());
        result.put("ranking", mapper.selectRepairmanRanking());
        return result;
    }

    private ZxtkWorkOrder requireAssigned(Long id, Long repairmanId) {
        ZxtkWorkOrder order = selectById(id);
        if (repairmanId == null || !repairmanId.equals(order.getRepairmanId())) {
            throw new ServiceException("该工单未分配给当前师傅");
        }
        return order;
    }

    private void changeStatus(ZxtkWorkOrder order, String expected, String target, Long repairmanId,
                              String note, BigDecimal amount, boolean completed, String action,
                              String operationType, Long operationId, String remark) {
        if (!expected.equals(order.getRepairOrder())) throw new ServiceException("工单状态已变化，请刷新后重试");
        int rows = mapper.updateStatus(order.getId(), expected, target, repairmanId, note, amount, completed);
        if (rows != 1) throw new ServiceException("工单状态更新失败，请刷新后重试");
        addLog(order, expected, target, action, operationType, operationId, remark);
    }

    private void addLog(ZxtkWorkOrder order, String from, String to, String action,
                        String operationType, Long operationId, String remark) {
        ZxtkWorkOrderLog log = new ZxtkWorkOrderLog();
        log.setWorkOrderId(order.getId());
        log.setWorkOrderNo(order.getWorkOrderNo());
        log.setFromStatus(from);
        log.setToStatus(to);
        log.setAction(action);
        log.setOperationType(operationType);
        log.setOperationId(operationId);
        log.setRemark(remark);
        mapper.insertLog(log);
    }

    /** 与 zxtk_work_order 字段长度对齐，避免超长输入触发数据库异常（SY-05/DB-07）。 */
    private static void validateFieldLengths(ZxtkWorkOrder order) {
        checkLength(order.getTitle(), 255, "工单标题");
        checkLength(order.getDescription(), 500, "故障描述");
        checkLength(order.getLocation(), 255, "位置描述");
        checkLength(order.getLocationDetail(), 255, "位置详情");
    }

    private static void checkLength(String value, int max, String label) {
        if (value != null && value.length() > max) {
            throw new ServiceException(label + "不能超过" + max + "个字符");
        }
    }

    private static boolean isOneOf(String value, String... allowed) {
        if (value == null) return false;
        for (String item : allowed) if (item.equals(value)) return true;
        return false;
    }

    private static String generateOrderNo(String type) {
        String prefix = "1".equals(type) ? "BX" : "2".equals(type) ? "YY" : "JJ";
        return prefix + new SimpleDateFormat("yyyyMMddHHmmssSSS").format(new Date())
                + String.format("%03d", ThreadLocalRandom.current().nextInt(1000));
    }
}
