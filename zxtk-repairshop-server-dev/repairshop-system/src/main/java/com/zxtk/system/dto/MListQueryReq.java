package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
public class MListQueryReq {
    @ApiModelProperty("姓名")
    private String userName;
//    @ApiModelProperty("专业Id")
//    private Integer collegeId;
    @ApiModelProperty("查询时间")
    private String queryTime;
    @ApiModelProperty("规则Id")
    private Integer ruleId;
    @ApiModelProperty("异常类型0-未打卡，1-已打卡，2-延迟，3-打卡位置偏移")
    private Integer checkInStatus;

    @Schema(description = "登陆用户Id")
    private String loginUserId;
    @Schema(description = "记录Id")
    private Long recordId;
}
