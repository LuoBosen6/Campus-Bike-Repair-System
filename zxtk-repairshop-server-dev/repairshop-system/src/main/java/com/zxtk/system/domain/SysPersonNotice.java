package com.zxtk.system.domain;

import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 个人通知公告对象 sys_person_notice
 * 
 * @author liuyong
 * @date 2026-01-13
 */
@Data
public class SysPersonNotice extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 公告ID */
    private Long personNoticeId;

    private Long userId;


    /** 公告通知ID */
    @Excel(name = "公告通知ID")
    private Long noticeId;

    /** 公告类型（1通知 2公告 3隐私政策 4注册协议） */
    @Excel(name = "公告类型", readConverterExp = "1=通知,2=公告,3=隐私政策,4=注册协议")
    private String noticeType;

    /** 状态（0未读取 1已读） */
    @Excel(name = "状态", readConverterExp = "0=未读取,1=已读")
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 公告标题 */
    private String noticeTitle;



    /** 公告内容 */
    private String noticeContent;


}
