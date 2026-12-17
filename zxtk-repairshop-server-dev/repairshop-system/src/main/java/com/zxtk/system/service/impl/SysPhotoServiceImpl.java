package com.zxtk.system.service.impl;

import java.util.Collections;
import java.util.List;

import com.zxtk.common.utils.DateUtils;
import com.zxtk.system.domain.SysPhotoManage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysPhotoMapper;
import com.zxtk.system.domain.SysPhoto;
import com.zxtk.system.service.ISysPhotoService;

/**
 * 照片Service业务层处理
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Service
public class SysPhotoServiceImpl implements ISysPhotoService {
    @Autowired
    private SysPhotoMapper sysPhotoMapper;

    /**
     * 查询照片
     *
     * @param photoId 照片主键
     * @return 照片
     */
    @Override
    public SysPhoto selectSysPhotoByPhotoId(Long photoId) {
        return sysPhotoMapper.selectSysPhotoByPhotoId(photoId);
    }

    /**
     * 查询照片列表
     *
     * @param sysPhoto 照片
     * @return 照片
     */
    @Override
    public List<SysPhoto> selectSysPhotoList(SysPhoto sysPhoto) {
        return sysPhotoMapper.selectSysPhotoList(sysPhoto);
    }

    /**
     * 新增照片
     *
     * @param sysPhoto 照片
     * @return 结果
     */
    @Override
    public int insertSysPhoto(SysPhoto sysPhoto) {
        sysPhoto.setCreateTime(DateUtils.getNowDate());
        return sysPhotoMapper.insertSysPhoto(sysPhoto);
    }

    /**
     * 修改照片
     *
     * @param sysPhoto 照片
     * @return 结果
     */
    @Override
    public int updateSysPhoto(SysPhoto sysPhoto) {
        sysPhoto.setUpdateTime(DateUtils.getNowDate());
        return sysPhotoMapper.updateSysPhoto(sysPhoto);
    }

    /**
     * 批量删除照片
     *
     * @param photoIds 需要删除的照片主键
     * @return 结果
     */
    @Override
    public int deleteSysPhotoByPhotoIds(Long[] photoIds) {
        return sysPhotoMapper.deleteSysPhotoByPhotoIds(photoIds);
    }

    /**
     * 删除照片信息
     *
     * @param photoId 照片主键
     * @return 结果
     */
    @Override
    public int deleteSysPhotoByPhotoId(Long photoId) {
        return sysPhotoMapper.deleteSysPhotoByPhotoId(photoId);
    }

    @Override
    public Long countByPhotoManageId(Long photoManageId) {
        return sysPhotoMapper.countByPhotoManageId(photoManageId);
    }

    @Override
    public String urlByPhotoManageId(Long photoManageId) {
        SysPhoto sysPhoto = sysPhotoMapper.urlByPhotoManageId(photoManageId);
        if (null != sysPhoto) {
            return sysPhoto.getPhotoUrl();
        }
        return null;

    }

    @Override
    public List<SysPhoto> ListByPhotoManageId(Long photoManageId) {
        return sysPhotoMapper.ListByPhotoManageId(photoManageId);
    }
}
