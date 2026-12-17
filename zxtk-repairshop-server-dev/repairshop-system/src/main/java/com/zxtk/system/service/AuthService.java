package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkUsers;
import com.zxtk.system.domain.dto.LoginDto;
import com.zxtk.system.vo.LoginVo;

public interface AuthService {
    int countByPhone(String phone);

    Boolean register(ZxtkUsers zxtkUsers);

    /** 校验验证码并返回登录用户，不负责生成 Token */
    LoginVo login(LoginDto loginDto);
}
