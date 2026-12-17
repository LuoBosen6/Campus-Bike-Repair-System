package com.zxtk.web.controller.system;

import java.util.Date;
import java.util.List;
import java.util.Set;

import com.zxtk.system.service.ISysUserService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.zxtk.common.constant.Constants;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.domain.entity.SysMenu;
import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.common.core.domain.model.LoginBody;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.core.text.Convert;
import com.zxtk.common.utils.DateUtils;
import com.zxtk.common.utils.SecurityUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.framework.web.service.SysLoginService;
import com.zxtk.framework.web.service.SysPermissionService;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.service.ISysConfigService;
import com.zxtk.system.service.ISysMenuService;

/**
 * 登录验证
 *
 * @author zxtk
 */
@Api(tags = "用户登录")
@RestController
@RequestMapping("/userLogin")
public class SysLoginController {
    @Autowired
    private SysLoginService loginService;

    @Autowired
    private ISysMenuService menuService;

    @Autowired
    private SysPermissionService permissionService;

    @Autowired
    private TokenService tokenService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private ISysUserService userService;

    /**
     * 登录方法
     *
     * @param loginBody 登录信息
     * @return 结果
     */
    @ApiOperation("用户名密码图片验证码登录")
    @PostMapping("/login")
    public AjaxResult login(@RequestBody LoginBody loginBody) {
        AjaxResult ajax = AjaxResult.success();
        //loginBody.setUsername(loginBody.getPhone());
        // 生成令牌
        String token = loginService.login(loginBody.getUsername(), loginBody.getPassword(), loginBody.getCode(), loginBody.getUuid());
        ajax.put(Constants.TOKEN, token);
        return ajax;
    }

    /**
     * 登录方法
     *
     * @param loginBody 登录信息
     * @return 结果
     */
    @ApiOperation("用户名密码无图片验证码登录")
    @PostMapping("/loginCode")
    public AjaxResult loginCode(@RequestBody LoginBody loginBody) {
        AjaxResult ajax = AjaxResult.success();
        loginBody.setUsername(loginBody.getPhone());
        // 生成令牌
        String token = loginService.login(loginBody.getUsername(), loginBody.getPassword(), loginBody.getUuid());
        ajax.put(Constants.TOKEN, token);
        return ajax;
    }

    /**
     * 登录方法
     *
     * @param loginBody 登录信息
     * @return 结果
     */
    @ApiOperation("用户名手机验证码登录")
    @PostMapping("/loginVerificationCode")
    public AjaxResult loginVerificationCode(@RequestBody LoginBody loginBody) {
        AjaxResult ajax = AjaxResult.success();
        loginBody.setUsername(loginBody.getPhone());
        // 生成令牌
        String token = loginService.loginVerificationCode(loginBody.getUsername(), loginBody.getPassword(), loginBody.getVerificationCode(), loginBody.getUuid());
        ajax.put(Constants.TOKEN, token);
        return ajax;
    }


    /**
     * 忘记密码
     *
     * @param loginBody 登录信息
     * @return 结果
     */
    @ApiOperation("忘记密码")
    @PostMapping("/forgetPassword")
    public AjaxResult forgetPassword(@RequestBody LoginBody loginBody) {
        AjaxResult ajax = AjaxResult.success();
        loginBody.setUsername(loginBody.getPhone());
        // 生成令牌
        String token = loginService.forgetPassword(loginBody.getUsername(), loginBody.getPassword(), loginBody.getVerificationCode(), loginBody.getUuid());
        ajax.put(Constants.TOKEN, token);
        return ajax;
    }


    /**
     * 获取用户信息
     *
     * @return 用户信息
     */
    @ApiOperation("用户信息")
    @GetMapping("getInfo")
    public AjaxResult getInfo() {
        LoginUser loginUser = SecurityUtils.getLoginUser();
        SysUser user = loginUser.getUser();
        // 角色集合
        Set<String> roles = permissionService.getRolePermission(user);
        // 权限集合
        Set<String> permissions = permissionService.getMenuPermission(user);
        if (!loginUser.getPermissions().equals(permissions)) {
            loginUser.setPermissions(permissions);
            tokenService.refreshToken(loginUser);
        }
        AjaxResult ajax = AjaxResult.success();
        ajax.put("user", user);
        ajax.put("roles", roles);
        ajax.put("permissions", permissions);
        ajax.put("isDefaultModifyPwd", initPasswordIsModify(user.getPwdUpdateDate()));
        ajax.put("isPasswordExpired", passwordIsExpiration(user.getPwdUpdateDate()));
        //ajax.put("userType",)
        return ajax;
    }

    /**
     * 获取路由信息
     *
     * @return 路由信息
     */
    @ApiOperation("用户菜单")
    @GetMapping("getRouters")
    public AjaxResult getRouters() {
        Long userId = SecurityUtils.getUserId();
        List<SysMenu> menus = menuService.selectMenuTreeByUserId(userId);
        return AjaxResult.success(menuService.buildMenus(menus));
    }

    // 检查初始密码是否提醒修改
    public boolean initPasswordIsModify(Date pwdUpdateDate) {
        Integer initPasswordModify = Convert.toInt(configService.selectConfigByKey("sys.account.initPasswordModify"));
        return initPasswordModify != null && initPasswordModify == 1 && pwdUpdateDate == null;
    }

    // 检查密码是否过期
    public boolean passwordIsExpiration(Date pwdUpdateDate) {
        Integer passwordValidateDays = Convert.toInt(configService.selectConfigByKey("sys.account.passwordValidateDays"));
        if (passwordValidateDays != null && passwordValidateDays > 0) {
            if (StringUtils.isNull(pwdUpdateDate)) {
                // 如果从未修改过初始密码，直接提醒过期
                return true;
            }
            Date nowDate = DateUtils.getNowDate();
            return DateUtils.differentDaysByMillisecond(nowDate, pwdUpdateDate) > passwordValidateDays;
        }
        return false;
    }


    @ApiOperation("获取当前登录用户信息（忽略传入的 userId，防止匿名遍历拖库）")
    @GetMapping(value = {"/info/{userId}"})
    public AjaxResult getDetailInfo(@PathVariable(value = "userId", required = false) Long userId) {
        LoginUser loginUser = SecurityUtils.getLoginUser();
        if (loginUser == null || loginUser.getUserId() == null) {
            return AjaxResult.error(401, "未登录或登录已过期");
        }
        SysUser sysUser = userService.selectUserById(loginUser.getUserId());
        return AjaxResult.success(sysUser);
    }
}
