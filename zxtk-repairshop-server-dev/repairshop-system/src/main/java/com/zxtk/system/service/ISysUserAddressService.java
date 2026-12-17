package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.SysUserAddress;

/**
 * 用户地址Service接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface ISysUserAddressService 
{
    /**
     * 查询用户地址
     * 
     * @param userAddressId 用户地址主键
     * @return 用户地址
     */
    public SysUserAddress selectSysUserAddressByUserAddressId(Long userAddressId);

    /**
     * 查询用户地址列表
     * 
     * @param sysUserAddress 用户地址
     * @return 用户地址集合
     */
    public List<SysUserAddress> selectSysUserAddressList(SysUserAddress sysUserAddress);

    /**
     * 新增用户地址
     * 
     * @param sysUserAddress 用户地址
     * @return 结果
     */
    public int insertSysUserAddress(SysUserAddress sysUserAddress);

    /**
     * 修改用户地址
     * 
     * @param sysUserAddress 用户地址
     * @return 结果
     */
    public int updateSysUserAddress(SysUserAddress sysUserAddress);

    /**
     * 批量删除用户地址
     * 
     * @param userAddressIds 需要删除的用户地址主键集合
     * @return 结果
     */
    public int deleteSysUserAddressByUserAddressIds(Long[] userAddressIds);

    /**
     * 删除用户地址信息
     * 
     * @param userAddressId 用户地址主键
     * @return 结果
     */
    public int deleteSysUserAddressByUserAddressId(Long userAddressId);
}
