package com.zxtk.system.domain.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
public class countWeekAttendanceRecordViewInfo {
    @Schema(name = "签到时间", description = "签到时间")
    private String checkInTime;
    @Schema(name = "周", description = "周")
    private String weekName;
    @Schema(name = "次数", description = "次数")
    private Integer countNum;
    @Schema(name = "签到状态", description = "签到状态")
    private Long checkInStatus;
}
