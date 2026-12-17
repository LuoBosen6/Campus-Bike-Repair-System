package com.zxtk.system.service.impl;

import java.util.List;
import com.zxtk.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysUserAddressMapper;
import com.zxtk.system.domain.SysUserAddress;
import com.zxtk.system.service.ISysUserAddressService;

/**
 * 用户地址Service业务层处理
 * 
 * @author liuyong
 * @date 2026-01-13
 */
@Service
public class SysUserAddressServiceImpl implements ISysUserAddressService 
{
    @Autowired
    private SysUserAddressMapper sysUserAddressMapper;

    /**
     * 查询用户地址
     * 
     * @param userAddressId 用户地址主键
     * @return 用户地址
     */
    @Override
    public SysUserAddress selectSysUserAddressByUserAddressId(Long userAddressId)
    {
        return sysUserAddressMapper.selectSysUserAddressByUserAddressId(userAddressId);
    }

    /**
     * 查询用户地址列表
     * 
     * @param sysUserAddress 用户地址
     * @return 用户地址
     */
    @Override
    public List<SysUserAddress> selectSysUserAddressList(SysUserAddress sysUserAddress)
    {
        return sysUserAddressMapper.selectSysUserAddressList(sysUserAddress);
    }

    /**
     * 新增用户地址
     * 
     * @param sysUserAddress 用户地址
     * @return 结果
     */
    @Override
    public int insertSysUserAddress(SysUserAddress sysUserAddress)
    {
        sysUserAddress.setCreateTime(DateUtils.getNowDate());
        return sysUserAddressMapper.insertSysUserAddress(sysUserAddress);
    }

    /**
     * 修改用户地址
     * 
     * @param sysUserAddress 用户地址
     * @return 结果
     */
    @Override
    public int updateSysUserAddress(SysUserAddress sysUserAddress)
    {
        sysUserAddress.setUpdateTime(DateUtils.getNowDate());
        return sysUserAddressMapper.updateSysUserAddress(sysUserAddress);
    }

    /**
     * 批量删除用户地址
     * 
     * @param userAddressIds 需要删除的用户地址主键
     * @return 结果
     */
    @Override
    public int deleteSysUserAddressByUserAddressIds(Long[] userAddressIds)
    {
        return sysUserAddressMapper.deleteSysUserAddressByUserAddressIds(userAddressIds);
    }

    /**
     * 删除用户地址信息
     * 
     * @param userAddressId 用户地址主键
     * @return 结果
     */
    @Override
    public int deleteSysUserAddressByUserAddressId(Long userAddressId)
    {
        return sysUserAddressMapper.deleteSysUserAddressByUserAddressId(userAddressId);
    }
}
