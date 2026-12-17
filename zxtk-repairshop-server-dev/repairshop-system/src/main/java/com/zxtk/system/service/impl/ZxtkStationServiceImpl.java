package com.zxtk.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.domain.ZxtkStation;
import com.zxtk.system.mapper.ZxtkStationMapper;
import com.zxtk.system.service.IZxtkStationService;

/**
 * 站点记录 服务层实现
 *
 * @author zxtk
 */
@Service
public class ZxtkStationServiceImpl implements IZxtkStationService
{
    @Autowired
    private ZxtkStationMapper zxtkStationMapper;

    @Override
    public ZxtkStation selectZxtkStationById(Long id)
    {
        return zxtkStationMapper.selectZxtkStationById(id);
    }

    @Override
    public List<ZxtkStation> selectZxtkStationList(ZxtkStation zxtkStation)
    {
        return zxtkStationMapper.selectZxtkStationList(zxtkStation);
    }

    @Override
    public int insertZxtkStation(ZxtkStation zxtkStation)
    {
        return zxtkStationMapper.insertZxtkStation(zxtkStation);
    }

    @Override
    public int updateZxtkStation(ZxtkStation zxtkStation)
    {
        return zxtkStationMapper.updateZxtkStation(zxtkStation);
    }

    @Override
    public int deleteZxtkStationById(Long id)
    {
        return zxtkStationMapper.deleteZxtkStationById(id);
    }

    @Override
    public int deleteZxtkStationByIds(Long[] ids)
    {
        return zxtkStationMapper.deleteZxtkStationByIds(ids);
    }
}
