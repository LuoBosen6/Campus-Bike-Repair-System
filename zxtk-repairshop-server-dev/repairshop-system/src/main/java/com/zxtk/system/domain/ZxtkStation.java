package com.zxtk.system.domain;

import java.math.BigDecimal;
import java.time.LocalTime;
import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 站点记录对象 zxtk_station
 *
 * @author zxtk
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkStation extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 站点名称 */
    private String stationName;

    /** 状态 */
    private String status;

    /** 地址 */
    private String location;

    /** 经度 */
    private BigDecimal lng;

    /** 纬度 */
    private BigDecimal lat;

    /** 营业开始时间 */
    private LocalTime openTime;

    /** 营业结束时间 */
    private LocalTime closeTime;

    /** 值班电话 */
    private String dutyPhone;

    /** 是否删除（0否 1是） */
    private Integer isDelete;
}
