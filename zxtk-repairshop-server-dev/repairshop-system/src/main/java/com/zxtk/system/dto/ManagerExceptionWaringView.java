package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 打卡异常数据
 */
@Data
public class ManagerExceptionWaringView {
    @ApiModelProperty("规则")
    private Integer ruleId;
    @ApiModelProperty("异常条数")
    private Integer recordCount;
    @ApiModelProperty("打卡状态")
    private Integer checkInStatus;
    @ApiModelProperty("记录Id")
    private String recordIds;
    @ApiModelProperty("导员Id")
    private String filterUserId;
}
