package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.util.Date;

@Data
public class IndexShowView  {
    /** 记录ID */
    @ApiModelProperty("记录ID")
    private Long recordId;

    @ApiModelProperty(name = "应签到时间")
    private String signInTime;

    @ApiModelProperty(name = "处理状态")
    private Integer handleStatus;

    /** 考勤方式 */
    @ApiModelProperty("考勤方式（1定位2人脸，3其他）")
    private Long checkType;

    @ApiModelProperty("打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;

    /** 打卡人员ID */
    @ApiModelProperty("打卡人员ID")
    private String userId;

    /** 打卡人员姓名 */
    @ApiModelProperty("打卡人员姓名")
    private String userName;

    /** 所属学院ID */
    @ApiModelProperty("所属学院ID")
    private String collegeId;

    /** 所属学院名称 */
    @ApiModelProperty("所属学院名称")
    private String collegeName;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @ApiModelProperty("应打卡打卡时间")
    private Date checkInTime;
}
