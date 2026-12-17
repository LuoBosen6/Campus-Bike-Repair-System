package com.zxtk.system.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "CountMonthAttendanceRecordInfoReq", description = "打卡对象")
public class CountMonthAttendanceRecordInfoReq {
    @ApiModelProperty("用户Id")
    private String  userId;
    @ApiModelProperty("月：1")
    private Integer  recordMonth;
    @ApiModelProperty("年：2025")
    private Integer  queryYear;
    @ApiModelProperty(name = "打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;

//    @Schema(description = "登陆用户Id")
//    private String loginUserId;
}
