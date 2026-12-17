package com.zxtk.system.domain;

import lombok.Data;
import io.swagger.v3.oas.annotations.media.Schema;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 跟踪记录对象 clue_tracking_info
 * 
 * @author liuyong
 * @date 2026-01-22
 */
@Schema(description = "跟踪记录对象")
@Data
public class ClueTrackingInfo extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 跟踪信息ID */
    @Schema(description = "${comment}")
    private Long clueTrackingInfoId;

    /** 考生信息ID */
    @Excel(name = "考生信息ID")
    @Schema(description = "考生信息ID")
    private Long studentInfoId;

    /** 负责老师ID */
    @Excel(name = "负责老师ID")
    @Schema(description = "负责老师ID")
    private Long teacherId;

    /** 负责老师姓名 */
    @Excel(name = "负责老师姓名")
    @Schema(description = "负责老师姓名")
    private String teacherName;

    /** 跟踪类型（0 电话跟踪 1，微信跟踪 2其他方式跟踪 ） */
    @Excel(name = "跟踪类型", readConverterExp = "0=,电=话跟踪,1=，微信跟踪,2=其他方式跟踪")
    @Schema(description = "跟踪类型")
    private String trackingType;

    /** 跟踪内容 */
    @Excel(name = "跟踪内容")
    @Schema(description = "跟踪内容")
    private String content;

    /** 跟踪图片 */
    @Excel(name = "跟踪图片")
    @Schema(description = "跟踪图片")
    private String contentUrl;

    /** 状态（） */
    @Excel(name = "状态", readConverterExp = "状态（）")
    @Schema(description = "状态")
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    @Schema(description = "状态")
    private String delFlag;

    /** 扩展字段1 */
    @Excel(name = "扩展字段1")
    @Schema(description = "扩展字段1")
    private String expend1;

    /** 扩展字段2 */
    @Excel(name = "扩展字段2")
    @Schema(description = "扩展字段2")
    private String expend2;

    /** 扩展字段3 */
    @Excel(name = "扩展字段3")
    @Schema(description = "扩展字段3")
    private String expend3;

    public void setClueTrackingInfoId(Long clueTrackingInfoId) 
    {
        this.clueTrackingInfoId = clueTrackingInfoId;
    }

    public Long getClueTrackingInfoId() 
    {
        return clueTrackingInfoId;
    }

    public void setStudentInfoId(Long studentInfoId) 
    {
        this.studentInfoId = studentInfoId;
    }

    public Long getStudentInfoId() 
    {
        return studentInfoId;
    }

    public void setTeacherId(Long teacherId) 
    {
        this.teacherId = teacherId;
    }

    public Long getTeacherId() 
    {
        return teacherId;
    }

    public void setTeacherName(String teacherName) 
    {
        this.teacherName = teacherName;
    }

    public String getTeacherName() 
    {
        return teacherName;
    }

    public void setTrackingType(String trackingType) 
    {
        this.trackingType = trackingType;
    }

    public String getTrackingType() 
    {
        return trackingType;
    }

    public void setContent(String content) 
    {
        this.content = content;
    }

    public String getContent() 
    {
        return content;
    }

    public void setContentUrl(String contentUrl) 
    {
        this.contentUrl = contentUrl;
    }

    public String getContentUrl() 
    {
        return contentUrl;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    public void setExpend1(String expend1) 
    {
        this.expend1 = expend1;
    }

    public String getExpend1() 
    {
        return expend1;
    }

    public void setExpend2(String expend2) 
    {
        this.expend2 = expend2;
    }

    public String getExpend2() 
    {
        return expend2;
    }

    public void setExpend3(String expend3) 
    {
        this.expend3 = expend3;
    }

    public String getExpend3() 
    {
        return expend3;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("clueTrackingInfoId", getClueTrackingInfoId())
            .append("studentInfoId", getStudentInfoId())
            .append("teacherId", getTeacherId())
            .append("teacherName", getTeacherName())
            .append("trackingType", getTrackingType())
            .append("content", getContent())
            .append("contentUrl", getContentUrl())
            .append("status", getStatus())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .append("expend1", getExpend1())
            .append("expend2", getExpend2())
            .append("expend3", getExpend3())
            .toString();
    }
}
