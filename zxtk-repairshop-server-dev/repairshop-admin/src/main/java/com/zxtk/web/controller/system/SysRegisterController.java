package com.zxtk.web.controller.system;

import com.zxtk.system.service.SmsService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.domain.model.RegisterBody;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.framework.web.service.SysRegisterService;
import com.zxtk.system.service.ISysConfigService;

/**
 * 注册验证
 *
 * @author zxtk
 */
@Api(tags = "用户注册")
@RestController
@RequestMapping("/userRegister")
public class SysRegisterController extends BaseController {
    @Autowired
    private SysRegisterService registerService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private SmsService smsService;

    @ApiOperation("注册接口")
    @PostMapping("/register")
    public AjaxResult register(@RequestBody RegisterBody user) {
        if (!("true".equals(configService.selectConfigByKey("sys.account.registerUser")))) {
            return error("当前系统没有开启注册功能！");
        }
        user.setUserType("01");
        if (null != user && null != user.getParentId()) {
            user.setUserType("02");
        }
        String msg = registerService.register(user);
        return StringUtils.isEmpty(msg) ? success() : error(msg);
    }

    @ApiOperation("发送验证码")
    @PostMapping("/verificationCode")
    public AjaxResult getVerificationCode(@RequestBody RegisterBody user) {
        if (!("true".equals(configService.selectConfigByKey("sys.account.verificationCode")))) {
            return error("当前系统没有开启验证码功能！");
        }
        Boolean msgResult = smsService.sendVerificationCode(user.getPhone());
        return msgResult ? success() : error("发送验证码失败");
    }
}
