package com.zxtk.system.domain.vo;

import lombok.Data;

import java.util.List;

@Data
public class RecordHistoryVo {
    /**
     * 考勤记录列表
     */
   // private List<ZxtkAttendanceRecordHistory> recordHistoryList;
    /*
    应打卡次数
     */
    private Long needCheInNum;
    /**
     * 打卡开始时间
     */
    private String signInStartTime;
    /**
     * 打卡结束时间
     */
    private String signInEndTime;
}
