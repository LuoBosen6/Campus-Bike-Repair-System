package com.zxtk.framework.web.service;

import com.zxtk.common.utils.SecurityUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.enums.UserStatus;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.MessageUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.service.ISysUserService;

/**
 * 用户验证处理
 *
 * @author zxtk
 */
@Service
public class UserDetailsServiceImpl implements UserDetailsService {
    private static final Logger log = LoggerFactory.getLogger(UserDetailsServiceImpl.class);

    @Autowired
    private ISysUserService userService;

    @Autowired
    private SysPasswordService passwordService;

    @Autowired
    private SysPermissionService permissionService;

    //手机验证码登录特殊标识
    @Value("${zxtk.phoneLabel}")
    private String phoneLabel;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        String queryName = username;

        if (null != username && username.contains(phoneLabel)) {
            queryName = username.split(phoneLabel)[0];
        }

        SysUser user = userService.selectUserByUserName(queryName);
        if (null != user && null != user.getParentId()) {
            SysUser userParent = userService.selectUserById(user.getParentId());
            if (null != userParent) {
                user.setParentName(userParent.getNickName());
            }
        }


        //手机号登录
        if (username.contains(phoneLabel)) {
            user.setPassword(SecurityUtils.encryptPassword("null"));
        }
        if (StringUtils.isNull(user)) {
            log.info("登录用户：{} 不存在.", username);
            throw new ServiceException(MessageUtils.message("user.not.exists"));
        } else if (UserStatus.DELETED.getCode().equals(user.getDelFlag())) {
            log.info("登录用户：{} 已被删除.", username);
            throw new ServiceException(MessageUtils.message("user.password.delete"));
        } else if (UserStatus.DISABLE.getCode().equals(user.getStatus())) {
            log.info("登录用户：{} 已被停用.", username);
            throw new ServiceException(MessageUtils.message("user.blocked"));
        }

        //二次加密
        //user.setPassword(SecurityUtils.encryptPassword(user.getPassword()));

        passwordService.validate(user);

        return createLoginUser(user);
    }

    public UserDetails createLoginUser(SysUser user) {
        return new LoginUser(user.getUserId(), user.getDeptId(), user, permissionService.getMenuPermission(user));
    }
}
