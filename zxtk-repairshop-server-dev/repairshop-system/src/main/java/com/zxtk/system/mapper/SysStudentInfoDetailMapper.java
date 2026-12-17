package com.zxtk.system.mapper;

import java.util.List;
import com.zxtk.system.domain.SysStudentInfoDetail;

/**
 * 考试院数据Mapper接口
 * 
 * @author liuyong
 * @date 2026-01-21
 */
public interface SysStudentInfoDetailMapper 
{
    /**
     * 查询考试院数据
     * 
     * @param studentInfoDetailId 考试院数据主键
     * @return 考试院数据
     */
    public SysStudentInfoDetail selectSysStudentInfoDetailByStudentInfoDetailId(Long studentInfoDetailId);

    /**
     * 查询考试院数据列表
     * 
     * @param sysStudentInfoDetail 考试院数据
     * @return 考试院数据集合
     */
    public List<SysStudentInfoDetail> selectSysStudentInfoDetailList(SysStudentInfoDetail sysStudentInfoDetail);

    /**
     * 新增考试院数据
     * 
     * @param sysStudentInfoDetail 考试院数据
     * @return 结果
     */
    public int insertSysStudentInfoDetail(SysStudentInfoDetail sysStudentInfoDetail);

    /**
     * 修改考试院数据
     * 
     * @param sysStudentInfoDetail 考试院数据
     * @return 结果
     */
    public int updateSysStudentInfoDetail(SysStudentInfoDetail sysStudentInfoDetail);

    /**
     * 删除考试院数据
     * 
     * @param studentInfoDetailId 考试院数据主键
     * @return 结果
     */
    public int deleteSysStudentInfoDetailByStudentInfoDetailId(Long studentInfoDetailId);

    /**
     * 批量删除考试院数据
     * 
     * @param studentInfoDetailIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSysStudentInfoDetailByStudentInfoDetailIds(Long[] studentInfoDetailIds);
}
