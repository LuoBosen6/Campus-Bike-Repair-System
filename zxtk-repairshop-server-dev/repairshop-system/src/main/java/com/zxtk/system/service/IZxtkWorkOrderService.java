package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.domain.ZxtkWorkOrderLog;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

public interface IZxtkWorkOrderService {
    ZxtkWorkOrder create(ZxtkWorkOrder order, Long userId);
    ZxtkWorkOrder selectById(Long id);
    ZxtkWorkOrder selectOwnedById(Long id, Long userId);
    List<ZxtkWorkOrder> selectList(ZxtkWorkOrder query);
    int update(ZxtkWorkOrder order);
    void cancel(Long id, Long userId);
    void accept(Long id, Long repairmanId);
    void arrive(Long id, Long repairmanId);
    void completeRepair(Long id, Long repairmanId, String repairNote, BigDecimal totalAmount);
    void confirmPickup(Long id, Long userId);
    int delete(Long id);
    List<ZxtkWorkOrderLog> selectLogs(Long id, Long userId);
    List<Map<String, Object>> selectRevenueList(Map<String, Object> params);
    Map<String, Object> selectRevenueSummary(Map<String, Object> params);
    Map<String, Object> dashboard();
}
