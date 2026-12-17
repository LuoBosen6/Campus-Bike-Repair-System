package com.zxtk.framework.security.filter;

import java.io.IOException;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import com.zxtk.common.constant.ClientApiConstants;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.utils.SecurityUtils;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.framework.web.service.TokenService;

/**
 * token过滤器 验证token有效性
 * 
 * @author zxtk
 */
@Component
public class JwtAuthenticationTokenFilter extends OncePerRequestFilter
{
    @Autowired
    private TokenService tokenService;

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        return ClientApiConstants.isPublicClientPath(request.getRequestURI(), request.getContextPath());
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException
    {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (StringUtils.isNotNull(loginUser) && StringUtils.isNull(SecurityUtils.getAuthentication()))
        {
            // AD-03 / FW-03：H5 会话与管理端会话物理隔离。
            // 本过滤器已跳过 /h5/**，能走到这里的都是管理端路径；H5 用户（userType 为 users/master）
            // 的 Token 一律拒绝，避免越权写入 sys_user（含 admin 行）或调用后台无权限注解的接口。
            String userType = loginUser.getUser() == null ? null : loginUser.getUser().getUserType();
            if ("users".equals(userType) || "master".equals(userType))
            {
                response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                response.setContentType("application/json;charset=UTF-8");
                response.getWriter().write("{\"code\":403,\"msg\":\"H5账号无权访问管理端接口\"}");
                return;
            }
            tokenService.verifyToken(loginUser);
            UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(loginUser, null, loginUser.getAuthorities());
            authenticationToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
            SecurityContextHolder.getContext().setAuthentication(authenticationToken);
        }
        chain.doFilter(request, response);
    }
}
