package com.zxtk.system.service.impl;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.SnowflakeIdUtil;
import com.zxtk.system.domain.ZxtkRepairman;
import com.zxtk.system.domain.ZxtkUsers;
import com.zxtk.system.domain.dto.LoginDto;
import com.zxtk.system.mapper.AuthMapper;
import com.zxtk.system.service.AuthService;
import com.zxtk.system.service.SmsService;
import com.zxtk.system.service.ZxtkRepairmanService;
import com.zxtk.system.service.ZxtkUsersService;
import com.zxtk.system.vo.LoginVo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.Map;

@Service
public class AuthServiceImpl implements AuthService {
    @Autowired
    private AuthMapper authMapper;
    @Autowired
    private ZxtkUsersService zxtkUsersService;
    @Autowired
    private ZxtkRepairmanService zxtkRepairmanService;
    @Autowired
    private SmsService smsService;

    @Override
    public int countByPhone(String phone) {
        return authMapper.countByPhone(phone);
    }

    @Override
    public Boolean register(ZxtkUsers zxtkUsers) {
        Boolean insertFlag = false;
        String code = zxtkUsers.getCode();
        // 统一走 SmsService 校验，复用失败计数与锁定，避免绕过 H5-03 的防穷举
        if (!Boolean.TRUE.equals(smsService.checkVerificationCode(zxtkUsers.getPhone(), code))) {
            return false;
        }

        // 验证码通过 校验手机号是否存在
        int rows = authMapper.countByPhone(zxtkUsers.getPhone());
        if (rows > 0) {
            return false;
        } else {
            ZxtkUsers user = new ZxtkUsers();
            user.setPhone(zxtkUsers.getPhone());
            user.setName(zxtkUsers.getName());
            user.setStatus("0");
            user.setAccount("US" + String.format("%010d", SnowflakeIdUtil.genId() % 10000000000L));
            insertFlag = zxtkUsersService.insert(user);
        }
        return insertFlag;
    }

    @Override
    public LoginVo login(LoginDto loginDto) {
        LoginVo  loginVo = new LoginVo();
        loginVo.setRole(loginDto.getRole());
        String phone = loginDto.getPhone();
        // 与 SmsServiceImpl 的失败计数/锁定保持同一条校验链路，防止 6 位验证码被穷举
        if (!Boolean.TRUE.equals(smsService.checkVerificationCode(phone, loginDto.getCode()))) {
            throw new ServiceException("验证码错误或已过期");
        }
        //区分司机还是用户
        String role   = loginDto.getRole();
        if ("users".equals(role)){
            ZxtkUsers user = zxtkUsersService.selectUserByPhone(loginDto.getPhone());
            if (user == null) {
                throw new ServiceException("该账户还未注册");
            }
            // 校验账号是否禁用 0正常 1禁用
            if ("1".equals(user.getStatus())) {
                throw new ServiceException("该账号已被禁用，请联系管理员");
            }
            loginVo.setUser(toUserMap(user));
        }else{
            ZxtkRepairman zxtkRepairman = zxtkRepairmanService.selectByPhone(phone);
            if (zxtkRepairman == null) {
                throw new ServiceException("系统没有该师傅信息，请联系管理员");
            }
            if ("1".equals(zxtkRepairman.getStatus())) {
                throw new ServiceException("您的账户已被禁用，请联系管理员");
            }
            loginVo.setUser(toDriverMap(zxtkRepairman));
        }
      return loginVo;
    }
    // 用户
    private Map<String, Object> toUserMap(ZxtkUsers u) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", u.getId());
        m.put("nickname", u.getName());
        m.put("phone", u.getPhone());
        m.put("account", u.getAccount());
        return m;
    }

    // 师傅
    private Map<String, Object> toDriverMap(ZxtkRepairman d) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", d.getId());
        m.put("name", d.getName());
        m.put("phone", d.getPhone());
        m.put("account", d.getAccount());
        return m;
    }
}
