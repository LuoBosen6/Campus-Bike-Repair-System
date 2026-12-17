package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.Date;

@Data
@Schema(description = "记录信息")
public class ExceptionsIndexShowView {
    /** 记录ID */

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
    @Schema(name = "所属学院名称",description = "所属学院名称")
    private Date exceptionRecordTime;

    /** 异常状态 */
    @Schema(name = "异常状态",description = "异常状态")
    private Long earlyWarningLevel;

    @Schema(name = "异常状态",description = "异常状态")
    private String earlyWarningType;

    @Schema(name = "处理状态",description = "处理状态")
    private Long handleStatus;

    private String recordId;
}
