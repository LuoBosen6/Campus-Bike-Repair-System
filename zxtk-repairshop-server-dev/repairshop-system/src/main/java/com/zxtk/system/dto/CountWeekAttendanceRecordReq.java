package com.zxtk.system.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "CountWeekAttendanceRecordReq", description = "周统计数据")
public class CountWeekAttendanceRecordReq {
    //    @ApiModelProperty("周：1")
//    private Integer  weekNum;
    @ApiModelProperty("周统计开始时间：1")
    private String startTime;
    @ApiModelProperty("周统计结束时间：1")
    private String endTime;

//    @ApiModelProperty("月：1")
//    private Integer recordMonth;
    @ApiModelProperty("用户ID")
    private String userId;
//    @ApiModelProperty("查询的年份")
//    private Integer queryYear;
    @Schema(description = "登陆用户Id")
    private String loginUserId;
}
