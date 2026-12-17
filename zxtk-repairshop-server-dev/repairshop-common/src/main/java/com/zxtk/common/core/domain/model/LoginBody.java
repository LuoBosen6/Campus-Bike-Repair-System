package com.zxtk.common.core.domain.model;

import lombok.Data;

/**
 * 用户登录对象
 *
 * @author zxtk
 */
@Data
public class LoginBody {
    /**
     * 用户名
     */
    private String username;

    /**
     * 用户密码
     */
    private String password;

    /**
     * 图片验证码
     */
    private String code;

    /**
     * 唯一标识
     */
    private String uuid;

    /**
     * 手机号
     */
    private String phone;

    /**
     * 手机验证码
     */
    private String verificationCode;

    /**
     * 父级id
     */
    private Long parentId;

    /**
     * 用户类型 00 系统 01 老师 02 代理
     */
    private String userType;




}
