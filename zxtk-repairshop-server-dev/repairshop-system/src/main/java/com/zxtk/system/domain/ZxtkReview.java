package com.zxtk.system.domain;

import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/** 工单服务评价，一张工单只能评价一次。 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkReview extends BaseEntity {
    private static final long serialVersionUID = 1L;

    private Long reviewId;
    private Long workOrderId;
    private Long userId;
    private Long repairmanId;
    private Integer rating;
    private String tags;
    private String content;
    private Integer isDelete;

    private String userName;
    private String masterName;
    private String workOrderNo;
}
