package com.zxtk.system.domain;

import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkRepairman  extends BaseEntity {
    private Long id;
    private String name;
    private String phone;
    private String acceptingOrders;
    private String jobNumber;
    private String automaticOrder;
    private Integer maxNum;
    private String skills;//技能标签
    private Integer isDelete;
    private String stationId;
    private String account;
    private String status;
    private String workStatus;
    private String serviceAreas;
    private String workPeriods;
    //join查询返回，数据库无此字段
    private String stationName;
}
