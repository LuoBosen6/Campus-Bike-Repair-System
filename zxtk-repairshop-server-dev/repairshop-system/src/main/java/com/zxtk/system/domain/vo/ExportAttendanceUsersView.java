package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import lombok.Data;

import java.util.Date;

@Data
public class ExportAttendanceUsersView {
    @Excel(name = "学院Id")
    private String collegeId;
    @Excel(name = "用户姓名")
    private String userName;
    @Excel(name = "学工号")
    private String userId;
    /**
     * 所属学院名称
     */
    @Excel(name = "所属学院名称")
    private String collegeName;

    /**
     * 应签到开始时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Excel(name = "应签到开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date signInStartTime;

    /**
     * 应签到结束时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Excel(name = "应签到结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date signInEndTime;

    /**
     * 打卡时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Excel(name = "打卡时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date checkInTime;

    /**
     * 考勤方式
     */
    @Excel(name = "考勤方式", readConverterExp = "1=定位,2=人脸,3=定位加人脸")
    private Long checkType;
    //

    /**
     * 打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移
     */
    @Excel(name = "打卡状态", readConverterExp = "0=未打卡,1=已打卡,3=打卡位置偏移")
    private Long checkInStatus;

    /**
     * 处理状态：0-未处理，1-已处理，2-处理中
     */
    @Excel(name = "处理状态", readConverterExp = "0=未处理,1=已处理")
    private Long handleStatus;

    /**
     * 处理方式（如：0电话、1微信、2其他方式等）
     */
    @Excel(name = "处理方式", readConverterExp = "0=电话,1=微信,2=其他方式")
    private Long handleType;

    /**
     * 处理人姓名
     */
    @Excel(name = "处理人姓名")
    private String handleUserName;


    /**
     * 处理说明
     */
    @Excel(name = "处理说明")
    private String handleNote;

    /**
     * 处理日期
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Excel(name = "处理日期", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date handleTime;


}
