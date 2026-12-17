package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.Date;

@Data
public class MShowView {
    /** 记录ID */
    @Schema(name = "记录ID",description = "记录ID")
    private Long recordId;

    @Schema(name = "应签到时间",description = "应签到时间")
    private String signInTime;

    @ApiModelProperty(name = "处理状态0未处理1已处理")
    @Schema(name = "处理状态",description = "处理状态")
    private Long handleStatus;

    /** 考勤方式 */
    @ApiModelProperty("考勤方式（1定位2人脸，3其他）")
    @Schema(name = "考勤方式（1定位2人脸，3其他）",description = "考勤方式（1定位2人脸，3其他）")
    private Long checkType;

    @Schema(name = "打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移",description = "打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;

    /** 打卡人员ID */
    @Schema(name = "打卡人员ID",description = "打卡人员ID")
    private String userId;

    /** 打卡人员姓名 */
    @Schema(name = "打卡人员姓名",description = "打卡人员姓名")
    private String userName;

    /** 所属学院ID */
    @Schema(name = "所属学院ID",description = "所属学院ID")
    private String collegeId;

    /** 所属学院名称 */
    @Schema(name = "所属学院名称",description = "所属学院名称")
    private String collegeName;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Schema(name = "打卡时间",description = "打卡时间")
    private Date checkInTime;
}
