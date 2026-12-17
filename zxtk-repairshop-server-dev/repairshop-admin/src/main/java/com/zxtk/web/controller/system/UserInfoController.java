package com.zxtk.web.controller.system;

import com.zxtk.system.domain.entity.ApiResponse;
import com.zxtk.system.service.WeComAuthService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.annotation.Resource;
import java.util.Map;

/**
 * @projectName: zxtk-feedback-server
 * @package: com.zxtk.feedbacks.controller
 * @className: UserInfoController
 * @author: liuyong
 * @description: ${description}
 * @date: 2025/7/26 10:00
 * @version: 1.0
 */

/**
 * 学生反馈Controller
 *
 * @author zxtk
 * @date 2025-07-24
 */
@Api(tags = "获取用户信息")
@Controller
@RequestMapping("/system/userinfo")
public class UserInfoController {

    @Resource
    private WeComAuthService weComAuthService;

    @ApiOperation("微信code获取用户id")
    @GetMapping("/api/wechat/user")
    @ResponseBody
    public ApiResponse<String> getUserInfo(@RequestParam String code) {
        try {
            String userId = weComAuthService.getUserIdByCode(code);
            return ApiResponse.success(userId);
        } catch (Exception e) {
            return ApiResponse.error(500, e.getMessage());
        }
    }

    @ApiOperation("微信code获取用户信息")
    @GetMapping("/api/userInfo")
    @ResponseBody
    public ApiResponse getUserDetailInfo(@RequestParam String code) {
        try {
            String userId = weComAuthService.getUserIdByCode(code);
            Map userInfo = weComAuthService.getUserInfo(userId);
            return ApiResponse.success(userInfo);
        } catch (Exception e) {
            return ApiResponse.error(500, e.getMessage());
        }
    }

    @ApiOperation("微信code获取用户信息")
    @GetMapping("/api/userInfoType")
    @ResponseBody
    public ApiResponse getUserDetailInfoType(@RequestParam String code, @RequestParam String type) {
        try {
            String userId = weComAuthService.getUserIdByCodeType(code, type);
            Map userInfo = weComAuthService.getUserInfo(userId);
            return ApiResponse.success(userInfo);
        } catch (Exception e) {
            return ApiResponse.error(500, e.getMessage());
        }
    }
}
