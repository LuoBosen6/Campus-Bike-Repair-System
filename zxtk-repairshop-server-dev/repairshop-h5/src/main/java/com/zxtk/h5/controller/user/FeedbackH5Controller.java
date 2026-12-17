package com.zxtk.h5.controller.user;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.constant.HttpStatus;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkFeedback;
import com.zxtk.system.service.ZxtkFeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/h5/feedback")
public class FeedbackH5Controller extends BaseController {
    @Autowired private ZxtkFeedbackService service;
    @Autowired private TokenService tokenService;

    @PostMapping
    public AjaxResult create(@RequestBody ZxtkFeedback feedback, HttpServletRequest request) {
        LoginUser loginUser = requireH5Login(request);
        feedback.setId(null);
        feedback.setUserId(loginUser.getUserId());
        feedback.setUserType(roleCode(loginUser));
        feedback.setStatus("0");
        return toAjax(service.insert(feedback));
    }

    @GetMapping("/my")
    public TableDataInfo my(ZxtkFeedback query, HttpServletRequest request) {
        LoginUser loginUser = requireH5Login(request);
        query.setUserId(loginUser.getUserId());
        query.setUserType(roleCode(loginUser));
        startPage();
        return getDataTable(service.selectAll(query));
    }

    private LoginUser requireH5Login(HttpServletRequest request) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null || loginUser.getUser() == null) {
            throw new ServiceException("未登录或登录已过期", HttpStatus.UNAUTHORIZED);
        }
        String role = loginUser.getUser().getUserType();
        if (!"users".equals(role) && !"master".equals(role)) throw new ServiceException("H5账号角色无效", HttpStatus.FORBIDDEN);
        return loginUser;
    }

    private String roleCode(LoginUser loginUser) {
        return "master".equals(loginUser.getUser().getUserType()) ? "2" : "1";
    }
}
