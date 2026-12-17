package com.zxtk.system.domain.vo;

import com.zxtk.common.annotation.Excel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class ZxtkAttendanceUsersImport {
    private static final long serialVersionUID = 1L;

    @Excel(name = "导员工号")
    private String filterUserId;

    @Excel(name = "导员姓名")
    private String filterUserName;

    /**
     * 成员ID（可关联用户表）
     */
    @ApiModelProperty("学生ID->001")
    @Excel(name = "学生学工号")
    private String userId;

    /**
     * 成员姓名
     */
    @ApiModelProperty("用户姓名->张三")
    @Excel(name = "学生姓名")
    private String userName;
    /**
     * 学院名称
     */
    @ApiModelProperty("学院名称-> 计算机学院")
    @Excel(name = "学院名称")
    private String collegeName;

    @Excel(name = "专业")
    private String major;
    @Excel(name = "班级")
    private String clazz;

    /**
     * 学院Id
     */
    @ApiModelProperty("学院Id-> 10001")
//    @Excel(name = "学院Id")
    private String collegeId;


    /**
     * 考勤日期范围
     */
    @Excel(name = "开始时间")
    private String attendanceDateRangeStart;
    @Excel(name = "结束时间")
    private String attendanceDateRangeEnd;
    /**
     * 应打卡地点
     */
    @Excel(name = "应打卡地点")
    private String signInLocation;


    @Excel(name = "请假类型")
    private String type;
}
