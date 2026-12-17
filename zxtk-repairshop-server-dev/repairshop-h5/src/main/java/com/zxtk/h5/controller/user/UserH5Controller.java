package com.zxtk.h5.controller.user;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.constant.HttpStatus;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.service.IZxtkWorkOrderService;
import io.swagger.annotations.Api;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import javax.servlet.http.HttpServletRequest;

@Api(tags = "H5端用户工单")
@RestController
@RequestMapping("/h5/workOrder")
public class UserH5Controller extends BaseController {
    @Autowired private IZxtkWorkOrderService service;
    @Autowired private TokenService tokenService;

    @PostMapping
    public AjaxResult create(@RequestBody ZxtkWorkOrder order, HttpServletRequest request) {
        return success(service.create(order, userId(request)));
    }

    @GetMapping("/my")
    public TableDataInfo myOrders(ZxtkWorkOrder query, HttpServletRequest request) {
        query.setUserId(userId(request));
        startPage();
        return getDataTable(service.selectList(query));
    }

    @GetMapping("/{id}")
    public AjaxResult detail(@PathVariable Long id, HttpServletRequest request) {
        return success(service.selectOwnedById(id, userId(request)));
    }

    @GetMapping("/{id}/logs")
    public AjaxResult logs(@PathVariable Long id, HttpServletRequest request) {
        return success(service.selectLogs(id, userId(request)));
    }

    @PutMapping("/{id}/cancel")
    public AjaxResult cancel(@PathVariable Long id, HttpServletRequest request) {
        service.cancel(id, userId(request));
        return success("工单已取消");
    }

    @PutMapping("/{id}/confirm")
    public AjaxResult confirmPickup(@PathVariable Long id, HttpServletRequest request) {
        service.confirmPickup(id, userId(request));
        return success("工单已完成");
    }

    private Long userId(HttpServletRequest request) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null) throw new ServiceException("未登录或登录已过期", HttpStatus.UNAUTHORIZED);
        if (loginUser.getUser() == null || !"users".equals(loginUser.getUser().getUserType())) {
            throw new ServiceException("当前账号不是用户账号", HttpStatus.FORBIDDEN);
        }
        return loginUser.getUserId();
    }
}
