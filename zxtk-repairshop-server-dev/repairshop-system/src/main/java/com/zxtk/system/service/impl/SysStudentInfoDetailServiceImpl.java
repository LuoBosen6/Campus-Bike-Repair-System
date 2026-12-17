package com.zxtk.system.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.DateUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.domain.vo.ZxtkAttendanceUsersImport;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysStudentInfoDetailMapper;
import com.zxtk.system.domain.SysStudentInfoDetail;
import com.zxtk.system.service.ISysStudentInfoDetailService;

/**
 * 考试院数据Service业务层处理
 *
 * @author liuyong
 * @date 2026-01-21
 */
@Service
public class SysStudentInfoDetailServiceImpl implements ISysStudentInfoDetailService {
    @Autowired
    private SysStudentInfoDetailMapper sysStudentInfoDetailMapper;

    /**
     * 查询考试院数据
     *
     * @param studentInfoDetailId
     *     考试院数据主键
     * @return 考试院数据
     */
    @Override
    public SysStudentInfoDetail selectSysStudentInfoDetailByStudentInfoDetailId(Long studentInfoDetailId) {
        return sysStudentInfoDetailMapper.selectSysStudentInfoDetailByStudentInfoDetailId(studentInfoDetailId);
    }

    /**
     * 查询考试院数据列表
     *
     * @param sysStudentInfoDetail
     *     考试院数据
     * @return 考试院数据
     */
    @Override
    public List<SysStudentInfoDetail> selectSysStudentInfoDetailList(SysStudentInfoDetail sysStudentInfoDetail) {
        return sysStudentInfoDetailMapper.selectSysStudentInfoDetailList(sysStudentInfoDetail);
    }

    /**
     * 新增考试院数据
     *
     * @param sysStudentInfoDetail
     *     考试院数据
     * @return 结果
     */
    @Override
    public int insertSysStudentInfoDetail(SysStudentInfoDetail sysStudentInfoDetail) {
        sysStudentInfoDetail.setCreateTime(DateUtils.getNowDate());
        return sysStudentInfoDetailMapper.insertSysStudentInfoDetail(sysStudentInfoDetail);
    }

    /**
     * 修改考试院数据
     *
     * @param sysStudentInfoDetail
     *     考试院数据
     * @return 结果
     */
    @Override
    public int updateSysStudentInfoDetail(SysStudentInfoDetail sysStudentInfoDetail) {
        sysStudentInfoDetail.setUpdateTime(DateUtils.getNowDate());
        return sysStudentInfoDetailMapper.updateSysStudentInfoDetail(sysStudentInfoDetail);
    }

    /**
     * 批量删除考试院数据
     *
     * @param studentInfoDetailIds
     *     需要删除的考试院数据主键
     * @return 结果
     */
    @Override
    public int deleteSysStudentInfoDetailByStudentInfoDetailIds(Long[] studentInfoDetailIds) {
        return sysStudentInfoDetailMapper.deleteSysStudentInfoDetailByStudentInfoDetailIds(studentInfoDetailIds);
    }

    /**
     * 删除考试院数据信息
     *
     * @param studentInfoDetailId
     *     考试院数据主键
     * @return 结果
     */
    @Override
    public int deleteSysStudentInfoDetailByStudentInfoDetailId(Long studentInfoDetailId) {
        return sysStudentInfoDetailMapper.deleteSysStudentInfoDetailByStudentInfoDetailId(studentInfoDetailId);
    }

    @Override
    public String importSysStudentInfoDetail(List<SysStudentInfoDetail> userList) {
        if (StringUtils.isNull(userList) || userList.size() == 0) {
            throw new ServiceException("导入用户数据不能为空！");
        }
        int failureNum = 0;
        StringBuilder successMsg = new StringBuilder();
        StringBuilder failureMsg = new StringBuilder();
        Map<Integer, String> errorMap = new HashMap<>();
        for (int i = 0; i < userList.size(); i++) {
            try {
                SysStudentInfoDetail thirdUser = userList.get(i);
                int rowNum = i + 1;
                if (org.apache.commons.lang3.StringUtils.isBlank(thirdUser.getStudentName())) {
                    failureNum++;
                    failureMsg.append("考生姓名不能为空");
                }
                if (org.apache.commons.lang3.StringUtils.isBlank(thirdUser.getStudentCode())) {
                    failureNum++;
                    failureMsg.append("考生考号不能为空");
                }
                if (org.apache.commons.lang3.StringUtils.isBlank(thirdUser.getStudentIdCardNo())) {
                    failureNum++;
                    failureMsg.append("考生身份证号不能为空");
                }

                // 记录错误信息
                if (failureMsg.length() > 0) {
                    errorMap.put(rowNum, failureMsg.toString());
                }

            } catch (Exception e) {
                failureNum++;
                String msg = "<br/>" + failureNum + " 导入失败：";
                failureMsg.append(msg + e.getMessage());
            }
        }
        if (failureNum > 0) {
            failureMsg.insert(0, "导入失败！共 " + failureNum + " 条数据格式不正确，错误如下：");
            throw new ServiceException(failureMsg.toString());
        } else {
            importSysStudentInfo(userList);
            successMsg.insert(0, "数据已全部导入成功！共 " + userList.size() + " 条");
        }
        return successMsg.toString();
    }

    private void importSysStudentInfo(List<SysStudentInfoDetail> userList) {

        if (userList == null || userList.size() == 0) {
            return;
        }
        for (SysStudentInfoDetail sysStudentInfoDetail : userList) {
            sysStudentInfoDetail.setCreateTime(DateUtils.getNowDate());
            sysStudentInfoDetailMapper.insertSysStudentInfoDetail(sysStudentInfoDetail);
        }

    }
}
