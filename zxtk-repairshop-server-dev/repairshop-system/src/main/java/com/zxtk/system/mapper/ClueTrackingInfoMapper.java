package com.zxtk.system.mapper;

import java.util.List;
import com.zxtk.system.domain.ClueTrackingInfo;

/**
 * 跟踪记录Mapper接口
 * 
 * @author liuyong
 * @date 2026-01-22
 */
public interface ClueTrackingInfoMapper 
{
    /**
     * 查询跟踪记录
     * 
     * @param clueTrackingInfoId 跟踪记录主键
     * @return 跟踪记录
     */
    public ClueTrackingInfo selectClueTrackingInfoByClueTrackingInfoId(Long clueTrackingInfoId);

    /**
     * 查询跟踪记录列表
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 跟踪记录集合
     */
    public List<ClueTrackingInfo> selectClueTrackingInfoList(ClueTrackingInfo clueTrackingInfo);

    /**
     * 新增跟踪记录
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 结果
     */
    public int insertClueTrackingInfo(ClueTrackingInfo clueTrackingInfo);

    /**
     * 修改跟踪记录
     * 
     * @param clueTrackingInfo 跟踪记录
     * @return 结果
     */
    public int updateClueTrackingInfo(ClueTrackingInfo clueTrackingInfo);

    /**
     * 删除跟踪记录
     * 
     * @param clueTrackingInfoId 跟踪记录主键
     * @return 结果
     */
    public int deleteClueTrackingInfoByClueTrackingInfoId(Long clueTrackingInfoId);

    /**
     * 批量删除跟踪记录
     * 
     * @param clueTrackingInfoIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteClueTrackingInfoByClueTrackingInfoIds(Long[] clueTrackingInfoIds);
}
