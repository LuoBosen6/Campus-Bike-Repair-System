package com.zxtk.system.service.impl;

import java.util.List;
import com.zxtk.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.ClueTrackingInfoMapper;
import com.zxtk.system.domain.ClueTrackingInfo;
import com.zxtk.system.service.IClueTrackingInfoService;

/**
 * 跟踪记录Service业务层处理
 * 
 * @author liuyong
 * @date 2026-01-22
 */
@Service
public class ClueTrackingInfoServiceImpl implements IClueTrackingInfoService 
{
    @Autowired
    private ClueTrackingInfoMapper clueTrackingInfoMapper;

    /**
     * 查询跟踪记录
     * 
     * @param clueTrackingInfoId 跟踪记录主键
     * @return 跟踪记录
     */
    @Override
    public ClueTrackingInfo selectClueTrackingInfoByClueTrackingInfoId(Long clueTrackingInfoId)
    {
        return clueTrackingInfoMapper.selectClueTrackingInfoByClueTrackingInfoId(clueTrackingInfoId);
    }

    /**
     * 查询跟踪记录列表
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 跟踪记录
     */
    @Override
    public List<ClueTrackingInfo> selectClueTrackingInfoList(ClueTrackingInfo clueTrackingInfo)
    {
        return clueTrackingInfoMapper.selectClueTrackingInfoList(clueTrackingInfo);
    }

    /**
     * 新增跟踪记录
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 结果
     */
    @Override
    public int insertClueTrackingInfo(ClueTrackingInfo clueTrackingInfo)
    {
        clueTrackingInfo.setCreateTime(DateUtils.getNowDate());
        return clueTrackingInfoMapper.insertClueTrackingInfo(clueTrackingInfo);
    }

    /**
     * 修改跟踪记录
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 结果
     */
    @Override
    public int updateClueTrackingInfo(ClueTrackingInfo clueTrackingInfo)
    {
        clueTrackingInfo.setUpdateTime(DateUtils.getNowDate());
        return clueTrackingInfoMapper.updateClueTrackingInfo(clueTrackingInfo);
    }

    /**
     * 批量删除跟踪记录
     * 
     * @param clueTrackingInfoIds 需要删除的跟踪记录主键
     * @return 结果
     */
    @Override
    public int deleteClueTrackingInfoByClueTrackingInfoIds(Long[] clueTrackingInfoIds)
    {
        return clueTrackingInfoMapper.deleteClueTrackingInfoByClueTrackingInfoIds(clueTrackingInfoIds);
    }

    /**
     * 删除跟踪记录信息
     * 
     * @param clueTrackingInfoId 跟踪记录主键
     * @return 结果
     */
    @Override
    public int deleteClueTrackingInfoByClueTrackingInfoId(Long clueTrackingInfoId)
    {
        return clueTrackingInfoMapper.deleteClueTrackingInfoByClueTrackingInfoId(clueTrackingInfoId);
    }
}
