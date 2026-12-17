package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.SysPhoto;

/**
 * 照片Service接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface ISysPhotoService 
{
    /**
     * 查询照片
     * 
     * @param photoId 照片主键
     * @return 照片
     */
    public SysPhoto selectSysPhotoByPhotoId(Long photoId);

    /**
     * 查询照片列表
     * 
     * @param sysPhoto 照片
     * @return 照片集合
     */
    public List<SysPhoto> selectSysPhotoList(SysPhoto sysPhoto);

    /**
     * 新增照片
     * 
     * @param sysPhoto 照片
     * @return 结果
     */
    public int insertSysPhoto(SysPhoto sysPhoto);

    /**
     * 修改照片
     * 
     * @param sysPhoto 照片
     * @return 结果
     */
    public int updateSysPhoto(SysPhoto sysPhoto);

    /**
     * 批量删除照片
     * 
     * @param photoIds 需要删除的照片主键集合
     * @return 结果
     */
    public int deleteSysPhotoByPhotoIds(Long[] photoIds);

    /**
     * 删除照片信息
     * 
     * @param photoId 照片主键
     * @return 结果
     */
    public int deleteSysPhotoByPhotoId(Long photoId);

    Long countByPhotoManageId(Long photoManageId);

    String urlByPhotoManageId(Long photoManageId);

    List<SysPhoto> ListByPhotoManageId(Long photoManageId);
}
