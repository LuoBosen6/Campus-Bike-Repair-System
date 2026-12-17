package com.zxtk.system.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.LocalTime;

/**
 * 校园修车铺工单。
 *
 * <p>状态：0待接单、1待到店、2维修中、3待取车、4已完成、5已取消、6已爽约。</p>
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkWorkOrder extends BaseEntity {
    private static final long serialVersionUID = 1L;

    private Long id;
    private String workOrderNo;
    private String repairOrder;
    private String type;
    private String img;
    private String location;
    private BigDecimal lng;
    private BigDecimal lat;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime appointmentDate;
    private LocalTime appointmentStartTime;
    private LocalTime appointmentEndTime;
    private Integer isDelete;
    private Long stationId;
    private String faultType;
    private String description;
    private String title;
    private Long userId;
    private Long repairmanId;
    private String locationDetail;
    private String repairNote;
    private BigDecimal totalAmount;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime completedTime;

    /** 查询联表展示字段。 */
    private String userName;
    private String userPhone;
    private String repairmanName;
    private String repairmanPhone;
    private String stationName;
}
