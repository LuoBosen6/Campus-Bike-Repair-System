/**
 * H5 端接口 Controller。
 */
package com.zxtk.h5.controller.auth;

import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkRepairman;
import com.zxtk.system.domain.ZxtkUsers;
import com.zxtk.system.domain.dto.LoginDto;
import com.zxtk.system.service.AuthService;
import com.zxtk.system.service.SmsService;
import com.zxtk.system.service.ZxtkRepairmanService;
import com.zxtk.system.service.ZxtkUsersService;
import com.zxtk.system.vo.LoginVo;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

@Api(tags = "小程序/登录注册")
@RestController
@RequestMapping("/h5/auth")
public class AuthController {
    @Autowired
    private SmsService smsService;
    @Autowired
    private AuthService authService;
    @Autowired
    private TokenService tokenService;
    @Autowired
    private ZxtkUsersService zxtkUsersService;
    @Autowired
    private ZxtkRepairmanService zxtkRepairmanService;

    @ApiOperation("测试接口")
    @GetMapping("/hello")
    public AjaxResult hello() {
        return AjaxResult.success("hello world");
    }

    @ApiOperation("发送短信")
    @PostMapping("/sms")
    public AjaxResult sms(@RequestParam String phone) {
        Boolean flag = smsService.sendVerificationCode(phone);
        if (flag) {
            return AjaxResult.success("短信发送成功");
        }
        return AjaxResult.error("短信发送失败");
    }

    @ApiOperation("注册")
    @PostMapping("/register")
    public AjaxResult register(@RequestBody ZxtkUsers zxtkUsers) {
        Boolean flag = authService.register(zxtkUsers);
        if (flag) {
            return AjaxResult.success("注册成功");
        }
        return AjaxResult.error("注册失败");
    }

    @ApiOperation("登录(修车师傅&用户)")
    @PostMapping("/login")
    public AjaxResult login(@RequestBody LoginDto loginDto) {
        LoginVo user = authService.login(loginDto);
        String token = tokenService.createToken(buildLoginUser(user));
        user.setToken(token);
        user.setRole(loginDto.getRole());
//        Map<String, Object> result = new HashMap<>();
//        result.put("token", token);
//        result.put("role",loginDto.getRole());
//        result.put("user", user);
        return AjaxResult.success(user);
    }

    @ApiOperation("获取当前登录用户信息")
    @GetMapping("/info")
    public AjaxResult info(HttpServletRequest request,String role) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null) {
            return AjaxResult.error(401, "未登录或登录已过期");
        }
        if ("master".equals(role)) {
            ZxtkRepairman zxtkRepairman = zxtkRepairmanService.selectById(loginUser.getUserId());
            if (zxtkRepairman == null) {
                return AjaxResult.error("该账户不存在，请联系管理员");
            }
            return AjaxResult.success(zxtkRepairman);

        }
        ZxtkUsers user = zxtkUsersService.selectUserById(loginUser.getUserId());
        if (user == null) {
            return AjaxResult.error("该账户不存在，请联系管理员");
        }
        return AjaxResult.success(user);



    }

    /**
     * 将 H5 用户转为 TokenService 所需的 LoginUser（复用管理端 JWT 机制）
     */
    private LoginUser buildLoginUser(LoginVo loginVo) {

        Map<String, Object> userMap = loginVo.getUser();
        String role = loginVo.getRole();


        SysUser sysUser = new SysUser();
        sysUser.setUserId(toLong(userMap.get("id")));
        String displayName = toStr(userMap.get("name"));
        if (displayName == null) displayName = toStr(userMap.get("nickname"));
        sysUser.setUserName(displayName);
        sysUser.setPhonenumber(toStr(userMap.get("phone")));
        // H5 用户与师傅可能来自两张表且主键会重复，Token 必须保留登录角色，
        // 受保护接口据此阻止用户 Token 越权调用师傅接口（反之亦然）。
        sysUser.setUserType(role);



//        // JWT / LoginUser.getUsername() 依赖 userName
//        sysUser.setUserName(user.getAccount() != null ? user.getAccount() : user.getPhone());
//        sysUser.setNickName(user.getName());


        LoginUser loginUser = new LoginUser();
        loginUser.setUserId(toLong(userMap.get("id")));
        loginUser.setUser(sysUser);
        loginUser.setPermissions(Collections.emptySet());
        return loginUser;
    }
    private static Long toLong(Object obj) {
        if (obj == null) return null;
        if (obj instanceof Number) return ((Number) obj).longValue();
        try { return Long.parseLong(obj.toString()); } catch (Exception e) { return null; }
    }

    private static String toStr(Object obj) {
        return obj == null ? null : obj.toString();
    }
    @PostMapping("logout")
    public AjaxResult logout(HttpServletRequest request) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser != null) {
            tokenService.delLoginUser(loginUser.getToken());
        }
        //清空security上下文
        SecurityContextHolder.clearContext();
        return AjaxResult.success("退出成功");

    }
}
