package com.zxtk.framework.web.service;

import com.zxtk.framework.manager.AsyncManager;
import com.zxtk.framework.manager.factory.AsyncFactory;
import com.zxtk.system.service.SmsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.zxtk.common.constant.CacheConstants;
import com.zxtk.common.constant.Constants;
import com.zxtk.common.constant.UserConstants;
import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.common.core.domain.model.RegisterBody;
import com.zxtk.common.core.redis.RedisCache;
import com.zxtk.common.exception.user.CaptchaException;
import com.zxtk.common.exception.user.CaptchaExpireException;
import com.zxtk.common.utils.DateUtils;
import com.zxtk.common.utils.MessageUtils;
import com.zxtk.common.utils.SecurityUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.service.ISysConfigService;
import com.zxtk.system.service.ISysUserService;

/**
 * 注册校验方法
 *
 * @author zxtk
 */
@Component
public class SysRegisterService {
    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private RedisCache redisCache;

    @Autowired
    private SmsService smsService;

    /**
     * 注册
     */
    public String register(RegisterBody registerBody) {
        String msg = "", username = registerBody.getUsername(), password = registerBody.getPassword();
        SysUser sysUser = new SysUser();
        //用户实际名称使用手机号
        sysUser.setUserName(registerBody.getPhone());

        // 验证码开关
        /*boolean captchaEnabled = configService.selectCaptchaEnabled();
        if (captchaEnabled) {
            validateCaptcha(username, registerBody.getCode(), registerBody.getUuid());
        }*/

        if (StringUtils.isEmpty(username)) {
            msg = "用户名不能为空";
        } else if (StringUtils.isEmpty(password)) {
            msg = "用户密码不能为空";
        } else if (username.length() < UserConstants.USERNAME_MIN_LENGTH || username.length() > UserConstants.USERNAME_MAX_LENGTH) {
            msg = "账户长度必须在2到20个字符之间";
        } else if (password.length() < UserConstants.PASSWORD_MIN_LENGTH || password.length() > UserConstants.PASSWORD_MAX_LENGTH) {
            msg = "密码长度必须在5到20个字符之间";
        } else if (!userService.checkUserNameUnique(sysUser)) {
            msg = "保存用户'" + username + "'失败，注册账号已存在";
        } else if (!smsService.checkVerificationCode(registerBody.getPhone(), registerBody.getVerificationCode())) {
            msg = "手机验证码失败";
        } else {
            sysUser.setNickName(username);
            sysUser.setPwdUpdateDate(DateUtils.getNowDate());
            sysUser.setPassword(SecurityUtils.encryptPassword(password));
            sysUser.setPhonenumber(registerBody.getPhone());
            sysUser.setUserType(registerBody.getUserType());
            sysUser.setParentId(registerBody.getParentId());

            boolean regFlag = userService.registerUser(sysUser);
            if (!regFlag) {
                msg = "注册失败,请联系系统管理人员";
            } else {
                AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
            }
        }
        return msg;
    }

    /**
     * 校验验证码
     *
     * @param username 用户名
     * @param code     验证码
     * @param uuid     唯一标识
     * @return 结果
     */
    public void validateCaptcha(String username, String code, String uuid) {
        String verifyKey = CacheConstants.CAPTCHA_CODE_KEY + StringUtils.nvl(uuid, "");
        String captcha = redisCache.getCacheObject(verifyKey);
        redisCache.deleteObject(verifyKey);
        if (captcha == null) {
            throw new CaptchaExpireException();
        }
        if (!code.equalsIgnoreCase(captcha)) {
            throw new CaptchaException();
        }
    }
}
