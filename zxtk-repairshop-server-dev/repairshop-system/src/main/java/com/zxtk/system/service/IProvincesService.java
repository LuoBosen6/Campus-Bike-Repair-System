package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.Provinces;

/**
 * 省级行政区Service接口
 * 
 * @author liuyong
 * @date 2026-01-21
 */
public interface IProvincesService 
{
    /**
     * 查询省级行政区
     * 
     * @param id 省级行政区主键
     * @return 省级行政区
     */
    public Provinces selectProvincesById(Long id);

    /**
     * 查询省级行政区列表
     * 
     * @param provinces 省级行政区
     * @return 省级行政区集合
     */
    public List<Provinces> selectProvincesList(Provinces provinces);

    /**
     * 新增省级行政区
     * 
     * @param provinces 省级行政区
     * @return 结果
     */
    public int insertProvinces(Provinces provinces);

    /**
     * 修改省级行政区
     * 
     * @param provinces 省级行政区
     * @return 结果
     */
    public int updateProvinces(Provinces provinces);

    /**
     * 批量删除省级行政区
     * 
     * @param ids 需要删除的省级行政区主键集合
     * @return 结果
     */
    public int deleteProvincesByIds(Long[] ids);

    /**
     * 删除省级行政区信息
     * 
     * @param id 省级行政区主键
     * @return 结果
     */
    public int deleteProvincesById(Long id);
}
