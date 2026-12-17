package com.zxtk.common.utils.attendance;

import lombok.Data;

import java.util.Date;
@Data
public class AttendanceRecord {
    private String attendanceGroupName;
    private Date signInDate;
    private Date signInStartTime;
    private Date signInEndTime;
}
