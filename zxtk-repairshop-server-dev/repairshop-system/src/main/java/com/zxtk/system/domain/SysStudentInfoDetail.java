package com.zxtk.system.domain;

import lombok.Data;
import io.swagger.v3.oas.annotations.media.Schema;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 考试院数据对象 sys_student_info_detail
 * 
 * @author liuyong
 * @date 2026-01-21
 */
@Schema(description = "考试院数据对象")
@Data
public class SysStudentInfoDetail extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 考生信息ID */
    @Schema(description = "${comment}")
    private Long studentInfoDetailId;

    /** 负责老师ID */
    @Excel(name = "负责老师ID")
    @Schema(description = "负责老师ID")
    private Long teacherId;

    /** 负责老师姓名 */
    @Excel(name = "负责老师姓名")
    @Schema(description = "负责老师姓名")
    private String teacherName;

    /** 代理老师ID */
    @Excel(name = "代理老师ID")
    @Schema(description = "代理老师ID")
    private Long teacherAgentId;

    /** 代理老师姓名 */
    @Excel(name = "代理老师姓名")
    @Schema(description = "代理老师姓名")
    private String teacherAgentName;

    /** 所在区域 */
    @Excel(name = "所在区域")
    @Schema(description = "所在区域")
    private String area;

    /** 年份 2025 */
    @Excel(name = "年份(例如2026)")
    @Schema(description = "年份(例如2026)")
    private String years;

    /** 考生姓名 */
    @Excel(name = "考生姓名")
    @Schema(description = "考生姓名")
    private String studentName;

    /** 考生号 */
    @Excel(name = "考生号")
    @Schema(description = "考生号")
    private String studentCode;

    /** 身份证号 */
    @Excel(name = "身份证号")
    @Schema(description = "身份证号")
    private String studentIdCardNo;

    /** 考生学校 */
    @Excel(name = "考生学校")
    @Schema(description = "考生学校")
    private String studentSchool;

    /** 报考层级 */
    @Excel(name = "报考层级")
    @Schema(description = "报考层级")
    private String level;

    /** 报考层级 */
    @Excel(name = "报考专业")
    @Schema(description = "报考专业")
    private String major;

    /** 信息类型（00基础信息 01正式信息） */
    @Excel(name = "信息类型", readConverterExp = "0=0基础信息,0=1正式信息")
    @Schema(description = "信息类型")
    private String infoType;

    /** 用户邮箱 */
    @Excel(name = "用户邮箱")
    @Schema(description = "用户邮箱")
    private String email;

    /** 手机号码 */
    @Excel(name = "手机号码")
    @Schema(description = "手机号码")
    private String phonenumber;

    /** 用户性别（0男 1女 2未知） */
    @Excel(name = "用户性别", readConverterExp = "0=男,1=女,2=未知")
    @Schema(description = "用户性别")
    private String sex;

    /** 状态（0未跟踪 1尝试跟踪 2 已跟踪） */
    @Excel(name = "状态", readConverterExp = "0=未跟踪,1=尝试跟踪,2=,已=跟踪")
    @Schema(description = "状态")
    private String status;

    /** 数据来源（采集上报，考试院，学工系统，其他） */
    @Excel(name = "数据来源", readConverterExp = "采=集上报，考试院，学工系统，其他")
    @Schema(description = "数据来源")
    private String source;

    /** 删除标志（0代表存在 2代表删除） */
    @Schema(description = "数据状态")
    private String delFlag;

    public void setStudentInfoDetailId(Long studentInfoDetailId) 
    {
        this.studentInfoDetailId = studentInfoDetailId;
    }

    public Long getStudentInfoDetailId() 
    {
        return studentInfoDetailId;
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

    public void setTeacherAgentId(Long teacherAgentId) 
    {
        this.teacherAgentId = teacherAgentId;
    }

    public Long getTeacherAgentId() 
    {
        return teacherAgentId;
    }

    public void setTeacherAgentName(String teacherAgentName) 
    {
        this.teacherAgentName = teacherAgentName;
    }

    public String getTeacherAgentName() 
    {
        return teacherAgentName;
    }

    public void setArea(String area) 
    {
        this.area = area;
    }

    public String getArea() 
    {
        return area;
    }

    public void setYears(String years) 
    {
        this.years = years;
    }

    public String getYears() 
    {
        return years;
    }

    public void setStudentName(String studentName) 
    {
        this.studentName = studentName;
    }

    public String getStudentName() 
    {
        return studentName;
    }

    public void setStudentCode(String studentCode) 
    {
        this.studentCode = studentCode;
    }

    public String getStudentCode() 
    {
        return studentCode;
    }

    public void setStudentIdCardNo(String studentIdCardNo) 
    {
        this.studentIdCardNo = studentIdCardNo;
    }

    public String getStudentIdCardNo() 
    {
        return studentIdCardNo;
    }

    public void setStudentSchool(String studentSchool) 
    {
        this.studentSchool = studentSchool;
    }

    public String getStudentSchool() 
    {
        return studentSchool;
    }

    public void setLevel(String level) 
    {
        this.level = level;
    }

    public String getLevel() 
    {
        return level;
    }

    public void setMajor(String major) 
    {
        this.major = major;
    }

    public String getMajor() 
    {
        return major;
    }

    public void setInfoType(String infoType) 
    {
        this.infoType = infoType;
    }

    public String getInfoType() 
    {
        return infoType;
    }

    public void setEmail(String email) 
    {
        this.email = email;
    }

    public String getEmail() 
    {
        return email;
    }

    public void setPhonenumber(String phonenumber) 
    {
        this.phonenumber = phonenumber;
    }

    public String getPhonenumber() 
    {
        return phonenumber;
    }

    public void setSex(String sex) 
    {
        this.sex = sex;
    }

    public String getSex() 
    {
        return sex;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setSource(String source) 
    {
        this.source = source;
    }

    public String getSource() 
    {
        return source;
    }

    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("studentInfoDetailId", getStudentInfoDetailId())
            .append("teacherId", getTeacherId())
            .append("teacherName", getTeacherName())
            .append("teacherAgentId", getTeacherAgentId())
            .append("teacherAgentName", getTeacherAgentName())
            .append("area", getArea())
            .append("years", getYears())
            .append("studentName", getStudentName())
            .append("studentCode", getStudentCode())
            .append("studentIdCardNo", getStudentIdCardNo())
            .append("studentSchool", getStudentSchool())
            .append("level", getLevel())
            .append("major", getMajor())
            .append("infoType", getInfoType())
            .append("email", getEmail())
            .append("phonenumber", getPhonenumber())
            .append("sex", getSex())
            .append("status", getStatus())
            .append("source", getSource())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
