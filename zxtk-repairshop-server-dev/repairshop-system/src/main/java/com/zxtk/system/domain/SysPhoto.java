package com.zxtk.system.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 照片对象 sys_photo
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Schema(description = "照片对象")
@Data
public class SysPhoto extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 照片ID
     */
    @Schema(description = "照片ID")
    private Long photoId;

    /**
     * 相册ID
     */
    @Excel(name = "相册ID")
    @Schema(description = "照片ID")
    private Long photoManageId;

    /**
     * 相册名称
     */
    @Excel(name = "相册名称")
    @Schema(description = "相册名称")
    private String photoName;

    /**
     * 创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "照片时间", width = 30, dateFormat = "yyyy-MM-dd")
    @Schema(description = "照片时间")
    private Date photoTime;

    /**
     * 照片地点
     */
    @Excel(name = "照片地点")
    @Schema(description = "照片地点")
    private String photoUrl;

    /**
     * 相册类型（00系统用户）
     */
    @Excel(name = "相册类型", readConverterExp = "0=0系统用户")
    @Schema(description = "相册类型")
    private String photoType;

    /**
     * 状态（0正常 1停用）
     */
    @Excel(name = "状态", readConverterExp = "0=正常,1=停用")
    @Schema(description = "状态 0=正常,1=停用")
    private String status;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    @Schema(description = "删除标志")
    private String delFlag;

    public void setPhotoId(Long photoId) {
        this.photoId = photoId;
    }

    public Long getPhotoId() {
        return photoId;
    }

    public void setPhotoManageId(Long photoManageId) {
        this.photoManageId = photoManageId;
    }

    public Long getPhotoManageId() {
        return photoManageId;
    }

    public void setPhotoName(String photoName) {
        this.photoName = photoName;
    }

    public String getPhotoName() {
        return photoName;
    }

    public void setPhotoTime(Date photoTime) {
        this.photoTime = photoTime;
    }

    public Date getPhotoTime() {
        return photoTime;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoType(String photoType) {
        this.photoType = photoType;
    }

    public String getPhotoType() {
        return photoType;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    public String getDelFlag() {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE).append("photoId", getPhotoId()).append("photoManageId", getPhotoManageId()).append("photoName", getPhotoName()).append("photoTime", getPhotoTime()).append("photoUrl", getPhotoUrl()).append("photoType", getPhotoType()).append("status", getStatus()).append("delFlag", getDelFlag()).append("createBy", getCreateBy()).append("createTime", getCreateTime()).append("updateBy", getUpdateBy()).append("updateTime", getUpdateTime()).append("remark", getRemark()).toString();
    }
}
