package com.zxtk.system.service.impl;

import java.util.List;

import com.zxtk.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysPersonNoticeMapper;
import com.zxtk.system.domain.SysPersonNotice;
import com.zxtk.system.service.ISysPersonNoticeService;

/**
 * 个人通知公告Service业务层处理
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Service
public class SysPersonNoticeServiceImpl implements ISysPersonNoticeService {
    @Autowired
    private SysPersonNoticeMapper sysPersonNoticeMapper;

    /**
     * 查询个人通知公告
     *
     * @param personNoticeId 个人通知公告主键
     * @return 个人通知公告
     */
    @Override
    public SysPersonNotice selectSysPersonNoticeByPersonNoticeId(Integer personNoticeId) {
        return sysPersonNoticeMapper.selectSysPersonNoticeByPersonNoticeId(personNoticeId);
    }

    /**
     * 查询个人通知公告列表
     *
     * @param sysPersonNotice 个人通知公告
     * @return 个人通知公告
     */
    @Override
    public List<SysPersonNotice> selectSysPersonNoticeList(SysPersonNotice sysPersonNotice) {
        return sysPersonNoticeMapper.selectSysPersonNoticeList(sysPersonNotice);
    }

    /**
     * 新增个人通知公告
     *
     * @param sysPersonNotice 个人通知公告
     * @return 结果
     */
    @Override
    public int insertSysPersonNotice(SysPersonNotice sysPersonNotice) {
        sysPersonNotice.setCreateTime(DateUtils.getNowDate());
        return sysPersonNoticeMapper.insertSysPersonNotice(sysPersonNotice);
    }

    /**
     * 修改个人通知公告
     *
     * @param sysPersonNotice 个人通知公告
     * @return 结果
     */
    @Override
    public int updateSysPersonNotice(SysPersonNotice sysPersonNotice) {
        sysPersonNotice.setUpdateTime(DateUtils.getNowDate());
        return sysPersonNoticeMapper.updateSysPersonNotice(sysPersonNotice);
    }

    /**
     * 批量删除个人通知公告
     *
     * @param personNoticeIds 需要删除的个人通知公告主键
     * @return 结果
     */
    @Override
    public int deleteSysPersonNoticeByPersonNoticeIds(Integer[] personNoticeIds) {
        return sysPersonNoticeMapper.deleteSysPersonNoticeByPersonNoticeIds(personNoticeIds);
    }

    /**
     * 删除个人通知公告信息
     *
     * @param personNoticeId 个人通知公告主键
     * @return 结果
     */
    @Override
    public int deleteSysPersonNoticeByPersonNoticeId(Integer personNoticeId) {
        return sysPersonNoticeMapper.deleteSysPersonNoticeByPersonNoticeId(personNoticeId);
    }


    @Override
    public Long totalByUserId(SysPersonNotice sysPersonNotice) {
        return sysPersonNoticeMapper.totalByUserId(sysPersonNotice);
    }
}
