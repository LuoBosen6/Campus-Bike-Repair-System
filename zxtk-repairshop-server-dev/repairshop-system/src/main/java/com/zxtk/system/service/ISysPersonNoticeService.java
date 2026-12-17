package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.SysPersonNotice;

/**
 * 个人通知公告Service接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface ISysPersonNoticeService 
{
    /**
     * 查询个人通知公告
     * 
     * @param personNoticeId 个人通知公告主键
     * @return 个人通知公告
     */
    public SysPersonNotice selectSysPersonNoticeByPersonNoticeId(Integer personNoticeId);

    /**
     * 查询个人通知公告列表
     * 
     * @param sysPersonNotice 个人通知公告
     * @return 个人通知公告集合
     */
    public List<SysPersonNotice> selectSysPersonNoticeList(SysPersonNotice sysPersonNotice);

    /**
     * 新增个人通知公告
     * 
     * @param sysPersonNotice 个人通知公告
     * @return 结果
     */
    public int insertSysPersonNotice(SysPersonNotice sysPersonNotice);

    /**
     * 修改个人通知公告
     * 
     * @param sysPersonNotice 个人通知公告
     * @return 结果
     */
    public int updateSysPersonNotice(SysPersonNotice sysPersonNotice);

    /**
     * 批量删除个人通知公告
     * 
     * @param personNoticeIds 需要删除的个人通知公告主键集合
     * @return 结果
     */
    public int deleteSysPersonNoticeByPersonNoticeIds(Integer[] personNoticeIds);

    /**
     * 删除个人通知公告信息
     * 
     * @param personNoticeId 个人通知公告主键
     * @return 结果
     */
    public int deleteSysPersonNoticeByPersonNoticeId(Integer personNoticeId);



    Long totalByUserId(SysPersonNotice sysPersonNotice);
}
