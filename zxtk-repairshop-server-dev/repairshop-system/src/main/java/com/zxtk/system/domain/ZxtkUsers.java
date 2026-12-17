package com.zxtk.system.domain;

import com.zxtk.common.core.domain.BaseEntity;
import io.swagger.models.auth.In;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkUsers  extends BaseEntity {
    private static final long serialVersionUID = 1L;
    private Long id;
    private String name;
    private String phone;
    private String code;
    private String status; //0 正常 1 禁用
    private String account;
    private Integer isDelete;
}
