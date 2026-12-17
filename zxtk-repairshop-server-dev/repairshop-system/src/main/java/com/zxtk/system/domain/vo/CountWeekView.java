package com.zxtk.system.domain.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.experimental.Accessors;

@Data
@Accessors(chain = true)
public class CountWeekView {
    //正常天数：
    @Schema(name = "正常天数", description = "正常天数")
    private Integer normalDays;
    //位置偏移：
    @Schema(name = "位置偏移", description = "位置偏移")
    private Integer positionOffset;
    //未打卡：
    @Schema(name = "未打卡", description = "未打卡")
    private Integer noClockIn;
    //迟到打卡
    @Schema(name = "迟到打卡", description = "迟到打卡")
    private Integer late;
    @Schema(name = "异常人数", description = "异常人数")
    private Integer exceptionNum;

    //开始时间
    private String startTime;
    //结束时间
    private String endTime;

}
