package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.ZxtkUsers;
import com.zxtk.system.service.ZxtkUsersService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@Api(tags = "用户管理")
@RestController
@RequestMapping("/repairshop/user")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class UserController extends BaseController {

    @Autowired
    private ZxtkUsersService zxtkUsersService;

    @ApiOperation("查询用户列表")
    @GetMapping("/list")
    public TableDataInfo list(ZxtkUsers zxtkUsers) {
        startPage();
        List<ZxtkUsers> list = zxtkUsersService.selectUserList(zxtkUsers);
        return getDataTable(list);
    }

    @ApiOperation("查询用户详情")
    @GetMapping("/{id}")
    public AjaxResult getInfo(@PathVariable Long id) {
        return AjaxResult.success(zxtkUsersService.selectUserById(id));
    }
}
