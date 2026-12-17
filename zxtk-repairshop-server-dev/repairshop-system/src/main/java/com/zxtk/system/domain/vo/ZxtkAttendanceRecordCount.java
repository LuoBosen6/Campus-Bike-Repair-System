package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.Date;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.system.domain.vo
 * @className: ZxtkAttendanceRecordCount
 * @author: liuyong
 * @description: 打卡统计
 * @date: 2026/1/24 20:27
 * @version: 1.0
 */
@Data
public class ZxtkAttendanceRecordCount {

    /**
     * 打卡人员ID
     */

    @Schema(name = "打卡人员ID", description = "打卡人员ID")
    private String userId;

    //剩余次数
    @Schema(name = "日打卡次数", description = "日打卡次数")
    private Integer checkInCount;


    @JsonFormat(pattern = "yyyy-MM-dd", timezone = "GMT+8")
    @Schema(name = "打卡日期", description = "打卡日期")
    private Date checkInDate;

    /**
     * 打卡人员姓名
     */
    @Schema(name = "打卡人员姓名", description = "打卡人员姓名")
    private String userName;

}
