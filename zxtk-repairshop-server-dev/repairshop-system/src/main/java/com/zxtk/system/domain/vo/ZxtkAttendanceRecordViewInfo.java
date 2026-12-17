package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.Date;

/**
 * 打卡记录对象 zxtk_attendance_record
 *
 * @author zxtk
 * @date 2025-10-14
 */
@Data
public class ZxtkAttendanceRecordViewInfo {
    private static final long serialVersionUID = 1L;

    private Long ruleId;
    /**
     * 打卡人员ID
     */
    @Excel(name = "打卡人员ID")
    @Schema(name = "打卡人员ID", description = "打卡人员ID")
    private String userId;
    //是否应该打卡
    private Boolean isCheckIn;
    //剩余次数
    private Integer residualNum;
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    //最新打卡时间
    private Date NewCheckInTime;

    /**
     * 打卡人员姓名
     */
    @Excel(name = "打卡人员姓名")
    @Schema(name = "打卡人员姓名", description = "打卡人员姓名")
    private String userName;

    /**
     * 所属学院ID
     */
    @Excel(name = "所属学院ID")
    @Schema(name = "所属学院ID", description = "所属学院ID")
    private String collegeId;

    /**
     * 所属学院名称
     */
    @Excel(name = "所属学院名称")
    @Schema(name = "所属学院名称", description = "所属学院名称")
    private String collegeName;


    /**
     * 应打卡经度
     */
    @Excel(name = "应打卡经度")
    @Schema(name = "应打卡经度", description = "应打卡经度")
    private String signInLongitude;

    /**
     * 应打卡维度
     */
    @Excel(name = "应打卡维度")
    @Schema(name = "应打卡维度", description = "应打卡维度")
    private String signInLatitude;

    /**
     * 应打卡范围（米）
     */
    @Excel(name = "应打卡范围", readConverterExp = "米=")
    @Schema(name = "应打卡范围", description = "应打卡范围")
    private Long signInRange;

//    /**
//     * 打卡时间
//     */
//    @JsonFormat(pattern = "yyyy-MM-dd", timezone = "GMT+8")
//    @Excel(name = "打卡时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
//    @Schema(name = "打卡时间",description = "打卡时间")
//    private Date checkInTime;
//
//
//    /**
//     * 打卡地点
//     */
//    @Excel(name = "打卡地点")
//    @Schema(name = "打卡地点",description = "打卡地点")
//    private String checkInLocation;

    /**
     * 考勤方式
     */
    @Excel(name = "考勤方式（1定位2人脸，3其他）")
    @Schema(name = "考勤方式（1定位2人脸，3其他）", description = "考勤方式（1定位2人脸，3其他）")
    private Long checkType;

    /**
     * 打卡人脸照片
     */
    @Excel(name = "打卡人脸照片")
    @Schema(name = "打卡人脸照片", description = "打卡人脸照片")
    private String faceImage;

    @ApiModelProperty("打卡信息")
    @Schema(name = "打卡信息", description = "打卡信息")
    private String checkInInfo;

    @ApiModelProperty("电子围栏")
    @Schema(name = "电子围栏", description = "电子围栏")
    private String signInLocation;


    //private ZxtkAttendanceRuleGroup zxtkAttendanceRuleGroup;


}
