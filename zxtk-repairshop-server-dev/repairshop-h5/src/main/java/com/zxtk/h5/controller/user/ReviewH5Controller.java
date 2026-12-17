package com.zxtk.h5.controller.user;

import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.constant.HttpStatus;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkReview;
import com.zxtk.system.service.IZxtkReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/h5/review")
public class ReviewH5Controller {
    @Autowired private IZxtkReviewService service;
    @Autowired private TokenService tokenService;
    @PostMapping public AjaxResult create(@RequestBody ZxtkReview review, HttpServletRequest request) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null) throw new ServiceException("未登录或登录已过期", HttpStatus.UNAUTHORIZED);
        if (loginUser.getUser() == null || !"users".equals(loginUser.getUser().getUserType())) {
            throw new ServiceException("当前账号不是用户账号", HttpStatus.FORBIDDEN);
        }
        return AjaxResult.success(service.create(review, loginUser.getUserId()));
    }
}
