package com.zxtk.web.controller.system;

import com.alibaba.fastjson2.JSONObject;
import com.zxtk.system.domain.entity.ApiResponse;
import com.zxtk.system.service.WeMinProgService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.annotation.Resource;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.web.controller.system
 * @className: WxcodeController
 * @author: liuyong
 * @description:
 * @date: 2026/1/22 9:41
 * @version: 1.0
 */
@Api(tags = "获取小程序二维码")
@Controller
@RequestMapping("/system/wechat")
public class WxcodeController {


    @Resource
    private WeMinProgService weMinProgService;


    @ApiOperation("获取小程序二维码")
    @GetMapping("/rq")
    @ResponseBody
    public ApiResponse<String> getWechat(@RequestParam String page, @RequestParam String type, @RequestParam String userId) {
        try {
            String accessToken = weMinProgService.getAccessToken("");

            // 2. 调用接口生成小程序码并保存到本地  type 正式版为 "release"，体验版为 "trial"，开发版为 "develop"。默认是正式版。
            // generateMiniProgramCode(accessToken, "pages/index/index", "mini_program_code.png");
            String base64Str = weMinProgService.generateQRCode(accessToken, page, type, userId);
            return ApiResponse.success(base64Str);
        } catch (Exception e) {
            return ApiResponse.error(500, e.getMessage());
        }
    }


}
