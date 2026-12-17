package com.zxtk.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.ProvincesMapper;
import com.zxtk.system.domain.Provinces;
import com.zxtk.system.service.IProvincesService;

/**
 * 省级行政区Service业务层处理
 * 
 * @author liuyong
 * @date 2026-01-21
 */
@Service
public class ProvincesServiceImpl implements IProvincesService 
{
    @Autowired
    private ProvincesMapper provincesMapper;

    /**
     * 查询省级行政区
     * 
     * @param id 省级行政区主键
     * @return 省级行政区
     */
    @Override
    public Provinces selectProvincesById(Long id)
    {
        return provincesMapper.selectProvincesById(id);
    }

    /**
     * 查询省级行政区列表
     * 
     * @param provinces 省级行政区
     * @return 省级行政区
     */
    @Override
    public List<Provinces> selectProvincesList(Provinces provinces)
    {
        return provincesMapper.selectProvincesList(provinces);
    }

    /**
     * 新增省级行政区
     * 
     * @param provinces 省级行政区
     * @return 结果
     */
    @Override
    public int insertProvinces(Provinces provinces)
    {
        return provincesMapper.insertProvinces(provinces);
    }

    /**
     * 修改省级行政区
     * 
     * @param provinces 省级行政区
     * @return 结果
     */
    @Override
    public int updateProvinces(Provinces provinces)
    {
        return provincesMapper.updateProvinces(provinces);
    }

    /**
     * 批量删除省级行政区
     * 
     * @param ids 需要删除的省级行政区主键
     * @return 结果
     */
    @Override
    public int deleteProvincesByIds(Long[] ids)
    {
        return provincesMapper.deleteProvincesByIds(ids);
    }

    /**
     * 删除省级行政区信息
     * 
     * @param id 省级行政区主键
     * @return 结果
     */
    @Override
    public int deleteProvincesById(Long id)
    {
        return provincesMapper.deleteProvincesById(id);
    }
}
