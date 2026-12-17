package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonInclude;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;
@Data
@Schema(description = "异常记录信息")
public class HandleExceptionsView {
    @Schema(name = "记录ID", description = "记录ID")
    private Long recordId;

    /**
     * 打卡人员ID
     */
    @Schema(name = "打卡人员ID",description = "打卡人员ID")
    private String userId;

    /**
     * 打卡人员姓名
     */
    @Schema(name = "打卡人员姓名",description = "打卡人员姓名")
    private String userName;

    /**
     * 所属学院ID
     */
    @Schema(name = "所属学院ID",description = "所属学院ID")
    private String collegeId;

    /**
     * 所属学院名称
     */
    @Schema(name = "所属学院名称",description = "所属学院名称")
    private String collegeName;

    @Schema(name = "打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移",description = "打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;

    @Schema(name = "应签到时间",description = "应签到时间")
    private String signInTime;


    @Schema(name = "处理状态：0-未处理，1-已处理",description = "处理状态：0-未处理，1-已处理")
    private Long handleStatus;

    /**
     * 处理方式（如：0电话、1微信、2其他方式等）
     */
    @Schema(name = "处理方式：如=：0电话、1微信、2其他方式等",description = "处理方式：如=：0电话、1微信、2其他方式等")
    private Long handleType;

    /**
     * 处理记录，上传截图，或者文字说明
     */
    @Schema(name = "处理记录，上传截图，或者文字说明",description = "处理记录，上传截图，或者文字说明")
    private String handleRecords;

    /**
     * 处理人
     */
    @Schema(name = "处理人",description = "处理人")
    private String handleUserId;

    /**
     * 处理人姓名
     */
    @Schema(name = "处理人姓名",description = "处理人姓名")
    private String handleUserName;


    /**
     * 处理说明
     */
    @Schema(name = "处理说明",description = "处理说明")
    private String handleNote;

    /**
     * 处理日期
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @Schema(name = "处理日期",description = "处理日期")
    private Date handleTime;
}
