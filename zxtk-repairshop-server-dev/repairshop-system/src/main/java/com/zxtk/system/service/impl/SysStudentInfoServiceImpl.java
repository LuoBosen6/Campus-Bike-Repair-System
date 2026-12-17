package com.zxtk.system.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.DateUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.domain.SysStudentInfoDetail;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.zxtk.system.mapper.SysStudentInfoMapper;
import com.zxtk.system.domain.SysStudentInfo;
import com.zxtk.system.service.ISysStudentInfoService;

/**
 * 信息采集Service业务层处理
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Service
public class SysStudentInfoServiceImpl implements ISysStudentInfoService {
    @Autowired
    private SysStudentInfoMapper sysStudentInfoMapper;

    /**
     * 查询信息采集
     *
     * @param studentInfoId
     *     信息采集主键
     * @return 信息采集
     */
    @Override
    public SysStudentInfo selectSysStudentInfoByStudentInfoId(Long studentInfoId) {
        return sysStudentInfoMapper.selectSysStudentInfoByStudentInfoId(studentInfoId);
    }

    /**
     * 查询信息采集列表
     *
     * @param sysStudentInfo
     *     信息采集
     * @return 信息采集
     */
    @Override
    public List<SysStudentInfo> selectSysStudentInfoList(SysStudentInfo sysStudentInfo) {
        return sysStudentInfoMapper.selectSysStudentInfoList(sysStudentInfo);
    }

    /**
     * 新增信息采集
     *
     * @param sysStudentInfo
     *     信息采集
     * @return 结果
     */
    @Override
    public int insertSysStudentInfo(SysStudentInfo sysStudentInfo) {
        sysStudentInfo.setCreateTime(DateUtils.getNowDate());
        return sysStudentInfoMapper.insertSysStudentInfo(sysStudentInfo);
    }

    /**
     * 修改信息采集
     *
     * @param sysStudentInfo
     *     信息采集
     * @return 结果
     */
    @Override
    public int updateSysStudentInfo(SysStudentInfo sysStudentInfo) {
        sysStudentInfo.setUpdateTime(DateUtils.getNowDate());
        return sysStudentInfoMapper.updateSysStudentInfo(sysStudentInfo);
    }

    /**
     * 批量删除信息采集
     *
     * @param studentInfoIds
     *     需要删除的信息采集主键
     * @return 结果
     */
    @Override
    public int deleteSysStudentInfoByStudentInfoIds(Long[] studentInfoIds) {
        return sysStudentInfoMapper.deleteSysStudentInfoByStudentInfoIds(studentInfoIds);
    }

    /**
     * 删除信息采集信息
     *
     * @param studentInfoId
     *     信息采集主键
     * @return 结果
     */
    @Override
    public int deleteSysStudentInfoByStudentInfoId(Long studentInfoId) {
        return sysStudentInfoMapper.deleteSysStudentInfoByStudentInfoId(studentInfoId);
    }

    @Override
    public String importSysStudentInfo(List<SysStudentInfo> userList) {

        if (StringUtils.isNull(userList) || userList.size() == 0) {
            throw new ServiceException("导入用户数据不能为空！");
        }
        int failureNum = 0;
        StringBuilder successMsg = new StringBuilder();
        StringBuilder failureMsg = new StringBuilder();
        Map<Integer, String> errorMap = new HashMap<>();
        for (int i = 0; i < userList.size(); i++) {
            try {
                SysStudentInfo thirdUser = userList.get(i);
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
            saveSysStudentInfo(userList);
            successMsg.insert(0, "数据已全部导入成功！共 " + userList.size() + " 条");
        }
        return successMsg.toString();
    }

    private void saveSysStudentInfo(List<SysStudentInfo> userList) {

        if (userList == null || userList.size() == 0) {
            return;
        }
        for (SysStudentInfo sysStudentInfo : userList) {
            sysStudentInfo.setCreateTime(DateUtils.getNowDate());
            sysStudentInfoMapper.insertSysStudentInfo(sysStudentInfo);
        }

    }
}
