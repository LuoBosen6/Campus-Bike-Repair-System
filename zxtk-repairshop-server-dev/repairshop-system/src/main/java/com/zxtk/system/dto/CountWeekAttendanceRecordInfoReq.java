package com.zxtk.system.dto;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@ApiModel(value = "CountWeekAttendanceRecordInfoReq", description = "周统计数据")
public class CountWeekAttendanceRecordInfoReq {
    //    @ApiModelProperty("周：1")
//    private Integer  weekNum;
//    @ApiModelProperty("月：1")
//    private Integer  recordMonth;
    @ApiModelProperty("用户ID")
    private String userId;
    @ApiModelProperty("打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;

    //    @ApiModelProperty("查询的年份")
//    private Integer queryYear;


    @ApiModelProperty("查询开始时间2025-10-13")
    private String startTime;
    //结束时间
    @ApiModelProperty("查询结束时间2025-10-19")
    private String endTime;
}
