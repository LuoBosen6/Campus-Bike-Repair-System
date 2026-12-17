package com.zxtk.system.service;

import java.util.List;
import com.zxtk.system.domain.SysStudentInfo;

/**
 * 信息采集Service接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface ISysStudentInfoService 
{
    /**
     * 查询信息采集
     * 
     * @param studentInfoId 信息采集主键
     * @return 信息采集
     */
    public SysStudentInfo selectSysStudentInfoByStudentInfoId(Long studentInfoId);

    /**
     * 查询信息采集列表
     * 
     * @param sysStudentInfo 信息采集
     * @return 信息采集集合
     */
    public List<SysStudentInfo> selectSysStudentInfoList(SysStudentInfo sysStudentInfo);

    /**
     * 新增信息采集
     * 
     * @param sysStudentInfo 信息采集
     * @return 结果
     */
    public int insertSysStudentInfo(SysStudentInfo sysStudentInfo);

    /**
     * 修改信息采集
     * 
     * @param sysStudentInfo 信息采集
     * @return 结果
     */
    public int updateSysStudentInfo(SysStudentInfo sysStudentInfo);

    /**
     * 批量删除信息采集
     * 
     * @param studentInfoIds 需要删除的信息采集主键集合
     * @return 结果
     */
    public int deleteSysStudentInfoByStudentInfoIds(Long[] studentInfoIds);

    /**
     * 删除信息采集信息
     * 
     * @param studentInfoId 信息采集主键
     * @return 结果
     */
    public int deleteSysStudentInfoByStudentInfoId(Long studentInfoId);

    String importSysStudentInfo(List<SysStudentInfo> userList);
}
