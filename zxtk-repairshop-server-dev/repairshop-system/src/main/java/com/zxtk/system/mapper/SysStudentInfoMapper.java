package com.zxtk.system.mapper;

import java.util.List;
import com.zxtk.system.domain.SysStudentInfo;
import org.apache.ibatis.annotations.Param;

/**
 * 信息采集Mapper接口
 * 
 * @author liuyong
 * @date 2026-01-13
 */
public interface SysStudentInfoMapper 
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
     * 删除信息采集
     * 
     * @param studentInfoId 信息采集主键
     * @return 结果
     */
    public int deleteSysStudentInfoByStudentInfoId(Long studentInfoId);

    /**
     * 批量删除信息采集
     * 
     * @param studentInfoIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysStudentInfoByStudentInfoIds(Long[] studentInfoIds);

    Long getBaseByDay(@Param("userId") String userId, @Param("startDate") String startDate, @Param("endDate") String endDate);

    Long getInfoByDay(@Param("userId") String userId, @Param("startDate") String startDate, @Param("endDate") String endDate);
}
