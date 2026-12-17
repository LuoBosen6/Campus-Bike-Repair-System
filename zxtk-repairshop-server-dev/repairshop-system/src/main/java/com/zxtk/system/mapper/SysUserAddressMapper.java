package com.zxtk.system.mapper;

import java.util.List;
import com.zxtk.system.domain.SysUserAddress;

/**
 * 用户地址Mapper接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface SysUserAddressMapper 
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
     * 删除用户地址
     * 
     * @param userAddressId 用户地址主键
     * @return 结果
     */
    public int deleteSysUserAddressByUserAddressId(Long userAddressId);

    /**
     * 批量删除用户地址
     * 
     * @param userAddressIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysUserAddressByUserAddressIds(Long[] userAddressIds);
}
