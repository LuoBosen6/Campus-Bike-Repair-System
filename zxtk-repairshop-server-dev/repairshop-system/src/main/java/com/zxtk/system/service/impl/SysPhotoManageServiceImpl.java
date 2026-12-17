package com.zxtk.system.service.impl;

import java.util.List;
import com.zxtk.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysPhotoManageMapper;
import com.zxtk.system.domain.SysPhotoManage;
import com.zxtk.system.service.ISysPhotoManageService;

/**
 * 相册管理Service业务层处理
 * 
 * @author liuyong
 * @date 2026-01-13
 */
@Service
public class SysPhotoManageServiceImpl implements ISysPhotoManageService 
{
    @Autowired
    private SysPhotoManageMapper sysPhotoManageMapper;

    /**
     * 查询相册管理
     * 
     * @param photoManageId 相册管理主键
     * @return 相册管理
     */
    @Override
    public SysPhotoManage selectSysPhotoManageByPhotoManageId(Long photoManageId)
    {
        return sysPhotoManageMapper.selectSysPhotoManageByPhotoManageId(photoManageId);
    }

    /**
     * 查询相册管理列表
     * 
     * @param sysPhotoManage 相册管理
     * @return 相册管理
     */
    @Override
    public List<SysPhotoManage> selectSysPhotoManageList(SysPhotoManage sysPhotoManage)
    {
        return sysPhotoManageMapper.selectSysPhotoManageList(sysPhotoManage);
    }

    /**
     * 新增相册管理
     * 
     * @param sysPhotoManage 相册管理
     * @return 结果
     */
    @Override
    public int insertSysPhotoManage(SysPhotoManage sysPhotoManage)
    {
        sysPhotoManage.setCreateTime(DateUtils.getNowDate());
        return sysPhotoManageMapper.insertSysPhotoManage(sysPhotoManage);
    }

    /**
     * 修改相册管理
     * 
     * @param sysPhotoManage 相册管理
     * @return 结果
     */
    @Override
    public int updateSysPhotoManage(SysPhotoManage sysPhotoManage)
    {
        sysPhotoManage.setUpdateTime(DateUtils.getNowDate());
        return sysPhotoManageMapper.updateSysPhotoManage(sysPhotoManage);
    }

    /**
     * 批量删除相册管理
     * 
     * @param photoManageIds 需要删除的相册管理主键
     * @return 结果
     */
    @Override
    public int deleteSysPhotoManageByPhotoManageIds(Long[] photoManageIds)
    {
        return sysPhotoManageMapper.deleteSysPhotoManageByPhotoManageIds(photoManageIds);
    }

    /**
     * 删除相册管理信息
     * 
     * @param photoManageId 相册管理主键
     * @return 结果
     */
    @Override
    public int deleteSysPhotoManageByPhotoManageId(Long photoManageId)
    {
        return sysPhotoManageMapper.deleteSysPhotoManageByPhotoManageId(photoManageId);
    }
}
