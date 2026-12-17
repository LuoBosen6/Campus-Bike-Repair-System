package com.zxtk.system.dto;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "CountMonthAttendanceRecordReq", description = "打卡对象")
public class CountMonthAttendanceRecordReq {
    @ApiModelProperty("用户Id")
    private String userId;
    @ApiModelProperty("月：1")
    private String recordMonth;

    @Schema(description = "登陆用户Id")
    private String loginUserId;
    @Schema(description = "查询的时间2025-10-24")
    private String queryTime;
}
