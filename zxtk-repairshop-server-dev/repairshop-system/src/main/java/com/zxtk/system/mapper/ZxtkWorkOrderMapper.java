package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.domain.ZxtkWorkOrderLog;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

public interface ZxtkWorkOrderMapper {
    ZxtkWorkOrder selectById(Long id);
    List<ZxtkWorkOrder> selectList(ZxtkWorkOrder query);
    int insert(ZxtkWorkOrder order);
    int update(ZxtkWorkOrder order);
    int updateStatus(@Param("id") Long id,
                     @Param("expectedStatus") String expectedStatus,
                     @Param("targetStatus") String targetStatus,
                     @Param("repairmanId") Long repairmanId,
                     @Param("repairNote") String repairNote,
                     @Param("totalAmount") BigDecimal totalAmount,
                     @Param("completed") boolean completed);
    int softDelete(Long id);
    int insertLog(ZxtkWorkOrderLog log);
    List<ZxtkWorkOrderLog> selectLogsByOrderNo(String workOrderNo);
    List<Map<String, Object>> selectRevenueList(Map<String, Object> params);
    Map<String, Object> selectRevenueSummary(Map<String, Object> params);
    Map<String, Object> selectDashboardStats();
    List<Map<String, Object>> selectDailyTrend();
    List<Map<String, Object>> selectFaultDistribution();
    List<Map<String, Object>> selectStationDistribution();
    List<Map<String, Object>> selectRepairmanRanking();
}
