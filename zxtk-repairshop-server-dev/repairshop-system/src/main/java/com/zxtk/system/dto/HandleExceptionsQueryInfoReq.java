package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class HandleExceptionsQueryInfoReq {
    @ApiModelProperty("处理记录Id")
    private String recordId;
    @ApiModelProperty(name = "处理用户Id必填")
    private String handleUserId;
}
