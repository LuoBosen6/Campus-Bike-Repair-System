package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.SysPhotoManage;

/**
 * 相册管理Service接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface ISysPhotoManageService 
{
    /**
     * 查询相册管理
     * 
     * @param photoManageId 相册管理主键
     * @return 相册管理
     */
    public SysPhotoManage selectSysPhotoManageByPhotoManageId(Long photoManageId);

    /**
     * 查询相册管理列表
     * 
     * @param sysPhotoManage 相册管理
     * @return 相册管理集合
     */
    public List<SysPhotoManage> selectSysPhotoManageList(SysPhotoManage sysPhotoManage);

    /**
     * 新增相册管理
     * 
     * @param sysPhotoManage 相册管理
     * @return 结果
     */
    public int insertSysPhotoManage(SysPhotoManage sysPhotoManage);

    /**
     * 修改相册管理
     * 
     * @param sysPhotoManage 相册管理
     * @return 结果
     */
    public int updateSysPhotoManage(SysPhotoManage sysPhotoManage);

    /**
     * 批量删除相册管理
     * 
     * @param photoManageIds 需要删除的相册管理主键集合
     * @return 结果
     */
    public int deleteSysPhotoManageByPhotoManageIds(Long[] photoManageIds);

    /**
     * 删除相册管理信息
     * 
     * @param photoManageId 相册管理主键
     * @return 结果
     */
    public int deleteSysPhotoManageByPhotoManageId(Long photoManageId);
}
