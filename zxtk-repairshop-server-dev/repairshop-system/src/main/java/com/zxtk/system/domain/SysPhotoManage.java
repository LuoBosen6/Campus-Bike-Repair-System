package com.zxtk.system.domain;

import java.util.Date;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 相册管理对象 sys_photo_manage
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Schema(description = "照片对象")
@Data
public class SysPhotoManage extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 相册ID
     */
    private Long photoManageId;

    /**
     * 用户ID
     */
    @Excel(name = "用户ID")
    private Long userId;

    /**
     * 相册名称
     */
    @Excel(name = "相册名称")
    private String photoManageName;

    /**
     * 创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "创建时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date photoManageTime;

    /**
     * 地点
     */
    @Excel(name = "地点")
    private String photoManageAddress;

    /**
     * 相册类型（00系统用户）
     */
    @Excel(name = "相册类型", readConverterExp = "0=0系统用户")
    private String photoManageType;

    /**
     * 账号状态（0正常 1停用）
     */
    @Excel(name = "账号状态", readConverterExp = "0=正常,1=停用")
    private String status;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

    /**
     * 相册照片数
     */
    private Long photoTotal;

    /**
     * 相册展示首图
     */
    private String photoFirstUrl;

    private List<SysPhoto> sysPhotoList;


}
