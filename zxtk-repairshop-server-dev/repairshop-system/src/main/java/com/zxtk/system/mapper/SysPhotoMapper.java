package com.zxtk.system.mapper;

import java.util.List;
import com.zxtk.system.domain.SysPhoto;

/**
 * 照片Mapper接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface SysPhotoMapper 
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
     * 删除照片
     * 
     * @param photoId 照片主键
     * @return 结果
     */
    public int deleteSysPhotoByPhotoId(Long photoId);

    /**
     * 批量删除照片
     * 
     * @param photoIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysPhotoByPhotoIds(Long[] photoIds);


    Long countByPhotoManageId(Long photoManageId);

    SysPhoto urlByPhotoManageId(Long photoManageId);

    List<SysPhoto> ListByPhotoManageId(Long photoManageId);
}
