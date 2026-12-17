package com.zxtk.system.service.impl;

import java.util.Date;
import java.util.List;

import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.system.domain.SysNotice;
import com.zxtk.system.domain.SysPersonNotice;
import com.zxtk.system.mapper.SysNoticeMapper;
import com.zxtk.system.mapper.SysPersonNoticeMapper;
import com.zxtk.system.mapper.SysUserMapper;
import com.zxtk.system.service.ISysNoticeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 * 公告 服务层实现
 *
 * @author zxtk
 */
@Service
public class SysNoticeServiceImpl implements ISysNoticeService {
    @Autowired
    private SysNoticeMapper noticeMapper;

    @Autowired
    private SysUserMapper sysUserMapper;

    @Autowired
    private SysPersonNoticeMapper sysPersonNoticeMapper;

    /**
     * 查询公告信息
     *
     * @param noticeId 公告ID
     * @return 公告信息
     */
    @Override
    public SysNotice selectNoticeById(Long noticeId) {
        return noticeMapper.selectNoticeById(noticeId);
    }

    /**
     * 查询公告列表
     *
     * @param notice 公告信息
     * @return 公告集合
     */
    @Override
    public List<SysNotice> selectNoticeList(SysNotice notice) {
        return noticeMapper.selectNoticeList(notice);
    }

    /**
     * 新增公告
     *
     * @param notice 公告信息
     * @return 结果
     */
    @Override
    public int insertNotice(SysNotice notice) {
        int result = noticeMapper.insertNotice(notice);
        if ("1".equals(notice.getNoticeType()) || "2".equals(notice.getNoticeType())) {
            //添加公告，给老师发公告 异步方法  待优化
            sendMessageTeacher(notice);
        }

        return result;
    }

    private void sendMessageTeacher(SysNotice notice) {

        SysUser sysUser = new SysUser();
        sysUser.setUserType("01");
        // 如果是通知和公告  插入个人信息列表
        List<SysUser> sysUserList = sysUserMapper.selectUserList(sysUser);
        if (null != sysUserList && sysUserList.size() > 0) {
            for (SysUser sysUser1 : sysUserList) {
                SysPersonNotice sysPersonNotice = new SysPersonNotice();
                sysPersonNotice.setUserId(sysUser1.getUserId());
                sysPersonNotice.setNoticeId(notice.getNoticeId());
                sysPersonNotice.setNoticeType(notice.getNoticeType());
                sysPersonNotice.setCreateTime(new Date());
                sysPersonNotice.setCreateBy(notice.getCreateBy());
                sysPersonNoticeMapper.insertSysPersonNotice(sysPersonNotice);
            }


        }

    }

    /**
     * 修改公告
     *
     * @param notice 公告信息
     * @return 结果
     */
    @Override
    public int updateNotice(SysNotice notice) {
        return noticeMapper.updateNotice(notice);
    }

    /**
     * 删除公告对象
     *
     * @param noticeId 公告ID
     * @return 结果
     */
    @Override
    public int deleteNoticeById(Long noticeId) {
        return noticeMapper.deleteNoticeById(noticeId);
    }

    /**
     * 批量删除公告信息
     *
     * @param noticeIds 需要删除的公告ID
     * @return 结果
     */
    @Override
    public int deleteNoticeByIds(Long[] noticeIds) {
        return noticeMapper.deleteNoticeByIds(noticeIds);
    }
}
