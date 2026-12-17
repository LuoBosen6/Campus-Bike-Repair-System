package com.zxtk.system.domain;

import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/** 工单状态流转审计记录。 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkWorkOrderLog extends BaseEntity {
    private static final long serialVersionUID = 1L;

    private Long id;
    private Long workOrderId;
    private String workOrderNo;
    private String fromStatus;
    private String toStatus;
    private String action;
    private String operationType;
    private Long operationId;
    private String remark;
}
