package com.zxtk.h5.controller.master;

import com.zxtk.common.core.domain.AjaxResult;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Api(tags = "小程序/师傅端")
@RestController
@RequestMapping("/h5/master")
public class MasterHelloController {

    @ApiOperation("测试接口")
    @GetMapping("/hello")
    public AjaxResult hello() {
        return AjaxResult.success("hello world");
    }
}
