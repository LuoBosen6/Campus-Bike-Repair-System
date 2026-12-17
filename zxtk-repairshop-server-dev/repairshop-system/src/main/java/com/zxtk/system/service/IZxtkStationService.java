package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.ZxtkStation;

/**
 * 站点记录 服务层
 *
 * @author zxtk
 */
public interface IZxtkStationService
{
    /**
     * 查询站点记录
     *
     * @param id 站点记录主键
     * @return 站点记录
     */
    public ZxtkStation selectZxtkStationById(Long id);

    /**
     * 查询站点记录列表
     *
     * @param zxtkStation 站点记录
     * @return 站点记录集合
     */
    public List<ZxtkStation> selectZxtkStationList(ZxtkStation zxtkStation);

    /**
     * 新增站点记录
     *
     * @param zxtkStation 站点记录
     * @return 结果
     */
    public int insertZxtkStation(ZxtkStation zxtkStation);

    /**
     * 修改站点记录
     *
     * @param zxtkStation 站点记录
     * @return 结果
     */
    public int updateZxtkStation(ZxtkStation zxtkStation);

    /**
     * 删除站点记录
     *
     * @param id 站点记录主键
     * @return 结果
     */
    public int deleteZxtkStationById(Long id);

    /**
     * 批量删除站点记录
     *
     * @param ids 需要删除的站点记录主键集合
     * @return 结果
     */
    public int deleteZxtkStationByIds(Long[] ids);
}
