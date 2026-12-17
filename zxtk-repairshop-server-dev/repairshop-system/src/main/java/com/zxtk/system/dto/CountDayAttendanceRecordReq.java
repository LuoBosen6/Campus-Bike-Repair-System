package com.zxtk.system.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "CountDayAttendanceRecordReq", description = "打卡对象")
public class CountDayAttendanceRecordReq {
    @ApiModelProperty("用户Id")
    private String  userId;
    @ApiModelProperty("月：1")
    private Integer  recordMonth;
    @Schema(description = "登陆用户Id")
    private String loginUserId;
}
