package com.zxtk.system.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "queryRecordByTimeReq", description = "打卡对象")
public class queryRecordByTimeReq {
    @ApiModelProperty("用户Id")
    private String  userId;
    @ApiModelProperty("查询日期")
    private String queryTime;
}
