package com.zxtk.system.service.impl;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.mapper.ZxtkWorkOrderMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyBoolean;
import static org.mockito.ArgumentMatchers.argThat;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * 工单状态机单元测试。
 *
 * <p>覆盖：非法状态流转、归属校验、金额合法性与精度、CAS 乐观更新冲突。</p>
 */
@ExtendWith(MockitoExtension.class)
class ZxtkWorkOrderServiceImplTest {

    @Mock
    private ZxtkWorkOrderMapper mapper;

    @InjectMocks
    private ZxtkWorkOrderServiceImpl service;

    private static final Long ORDER_ID = 100L;
    private static final Long MASTER_ID = 7L;
    private static final Long OTHER_MASTER_ID = 8L;
    private static final Long USER_ID = 2L;

    private ZxtkWorkOrder order(String status) {
        ZxtkWorkOrder o = new ZxtkWorkOrder();
        o.setId(ORDER_ID);
        o.setWorkOrderNo("BX20260101000000001");
        o.setRepairOrder(status);
        o.setUserId(USER_ID);
        o.setRepairmanId(MASTER_ID);
        return o;
    }

    // ---------- 非法状态流转 ----------

    @Test
    @DisplayName("已取消工单不能接单")
    void accept_cancelledOrder_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("5"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.accept(ORDER_ID, MASTER_ID));

        assertEquals("工单状态已变化，请刷新后重试", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    @Test
    @DisplayName("待接单工单不能直接完工")
    void complete_pendingOrder_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("0"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.completeRepair(ORDER_ID, MASTER_ID, "已修好", BigDecimal.TEN));

        assertEquals("工单状态已变化，请刷新后重试", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    @Test
    @DisplayName("工单未分配给当前师傅时不允许到店/完工")
    void arrive_notAssignedMaster_rejected() {
        ZxtkWorkOrder o = order("1");
        o.setRepairmanId(OTHER_MASTER_ID);
        when(mapper.selectById(ORDER_ID)).thenReturn(o);

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.arrive(ORDER_ID, MASTER_ID));

        assertEquals("该工单未分配给当前师傅", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    // ---------- 正常流转 ----------

    @Test
    @DisplayName("待接单 -> 接单：写入接单师傅并记录日志")
    void accept_pendingOrder_ok() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("0"));
        when(mapper.updateStatus(eq(ORDER_ID), eq("0"), eq("1"), eq(MASTER_ID), any(), any(), eq(false)))
                .thenReturn(1);

        service.accept(ORDER_ID, MASTER_ID);

        verify(mapper).updateStatus(eq(ORDER_ID), eq("0"), eq("1"), eq(MASTER_ID), any(), any(), eq(false));
        verify(mapper).insertLog(any());
    }

    @Test
    @DisplayName("并发下 CAS 更新失败时提示刷新且不写日志")
    void accept_concurrentConflict_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("0"));
        when(mapper.updateStatus(eq(ORDER_ID), eq("0"), eq("1"), eq(MASTER_ID), any(), any(), eq(false)))
                .thenReturn(0);

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.accept(ORDER_ID, MASTER_ID));

        assertEquals("工单状态更新失败，请刷新后重试", ex.getMessage());
        verify(mapper, never()).insertLog(any());
    }

    // ---------- 金额校验 ----------

    @Test
    @DisplayName("维修金额不能为负")
    void complete_negativeAmount_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("2"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.completeRepair(ORDER_ID, MASTER_ID, "修好", new BigDecimal("-1")));

        assertEquals("维修金额不能小于0", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    @Test
    @DisplayName("维修金额超出 DECIMAL(12,2) 上限时拒绝")
    void complete_amountOverflow_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("2"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.completeRepair(ORDER_ID, MASTER_ID, "修好", new BigDecimal("10000000000.00")));

        assertEquals("维修金额不能超过 9999999999.99", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    @Test
    @DisplayName("超过两位小数的金额按 HALF_UP 舍入到两位")
    void complete_roundsAmountToTwoDecimals() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("2"));
        when(mapper.updateStatus(eq(ORDER_ID), eq("2"), eq("3"), any(), any(), any(), eq(false)))
                .thenReturn(1);

        service.completeRepair(ORDER_ID, MASTER_ID, "修好", new BigDecimal("19.995"));

        org.mockito.ArgumentCaptor<BigDecimal> amount = org.mockito.ArgumentCaptor.forClass(BigDecimal.class);
        verify(mapper).updateStatus(eq(ORDER_ID), eq("2"), eq("3"), any(), any(), amount.capture(), eq(false));
        // 19.995 -> 20.00（HALF_UP 到两位），与 zxtk_work_order.amount DECIMAL(12,2) 一致
        assertEquals(0, new BigDecimal("20.00").compareTo(amount.getValue()));
    }

    // ---------- 归属校验 ----------

    @Test
    @DisplayName("用户不能查看他人订单")
    void selectOwnedById_otherUser_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("2"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.selectOwnedById(ORDER_ID, 999L));

        assertEquals("无权查看该工单", ex.getMessage());
    }

    @Test
    @DisplayName("仅待接单/待到店状态允许用户取消")
    void cancel_completedOrder_rejected() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("4"));

        ServiceException ex = assertThrows(ServiceException.class,
                () -> service.cancel(ORDER_ID, USER_ID));

        assertEquals("当前状态不能取消", ex.getMessage());
        verify(mapper, never()).updateStatus(any(), any(), any(), any(), any(), any(), anyBoolean());
    }

    @Test
    @DisplayName("待取车状态用户确认取车后进入已完成并写入完成时间")
    void confirmPickup_waitingPickup_ok() {
        when(mapper.selectById(ORDER_ID)).thenReturn(order("3"));
        when(mapper.updateStatus(eq(ORDER_ID), eq("3"), eq("4"), any(), any(), any(), eq(true)))
                .thenReturn(1);

        service.confirmPickup(ORDER_ID, USER_ID);

        verify(mapper).updateStatus(eq(ORDER_ID), eq("3"), eq("4"), any(), any(), any(), eq(true));
        verify(mapper).insertLog(any());
    }
}
