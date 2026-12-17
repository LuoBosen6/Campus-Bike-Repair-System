package com.zxtk.framework.security.filter;

import com.zxtk.common.core.domain.entity.SysUser;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.utils.SecurityUtils;
import com.zxtk.framework.web.service.TokenService;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.mock.web.MockFilterChain;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;
import org.springframework.security.core.context.SecurityContextHolder;

import java.io.IOException;
import java.util.Collections;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * JWT 过滤器 / 多端会话隔离测试。
 *
 * <p>验证：H5 用户（users/master）的 Token 不能访问管理端路径；管理端用户可正常通过；
 * 并验证 Spring Security 过滤链确实跳过 /h5/**（H5 由 Controller 自己校验 Token）。</p>
 */
@ExtendWith(MockitoExtension.class)
class JwtAuthenticationTokenFilterTest {

    @Mock
    private TokenService tokenService;

    @InjectMocks
    private JwtAuthenticationTokenFilter filter;

    @BeforeEach
    void clearContext() {
        SecurityContextHolder.clearContext();
    }

    @AfterEach
    void tearDown() {
        SecurityContextHolder.clearContext();
    }

    private LoginUser loginUser(String userType) {
        SysUser user = new SysUser();
        user.setUserId(2L);
        user.setUserName("tester");
        user.setUserType(userType);
        LoginUser loginUser = new LoginUser();
        loginUser.setUserId(2L);
        loginUser.setUser(user);
        loginUser.setPermissions(Collections.emptySet());
        return loginUser;
    }

    private MockHttpServletRequest request(String uri) {
        MockHttpServletRequest request = new MockHttpServletRequest("GET", uri);
        request.setRequestURI(uri);
        request.setServletPath(uri);
        return request;
    }

    @Test
    @DisplayName("H5 用户 Token 访问管理端路径被 403 拒绝，不进入过滤链")
    void h5UserToken_onAdminPath_isRejected() throws Exception {
        MockHttpServletRequest request = request("/repairshop/station/list");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        when(tokenService.getLoginUser(any())).thenReturn(loginUser("users"));

        filter.doFilter(request, response, chain);

        assertEquals(403, response.getStatus());
        assertEquals("{\"code\":403,\"msg\":\"H5账号无权访问管理端接口\"}", response.getContentAsString());
        // 请求被直接拒绝，不会继续向下走
        assertNull(chain.getRequest());
        verify(tokenService, never()).verifyToken(any());
    }

    @Test
    @DisplayName("师傅端 Token 访问管理端路径同样被 403 拒绝")
    void masterToken_onAdminPath_isRejected() throws Exception {
        MockHttpServletRequest request = request("/system/user/list");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        when(tokenService.getLoginUser(any())).thenReturn(loginUser("master"));

        filter.doFilter(request, response, chain);

        assertEquals(403, response.getStatus());
        assertNull(chain.getRequest());
        verify(tokenService, never()).verifyToken(any());
    }

    @Test
    @DisplayName("管理员 Token 正常通过并写入 SecurityContext")
    void adminToken_onAdminPath_passesThrough() throws Exception {
        MockHttpServletRequest request = request("/repairshop/station/list");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        LoginUser admin = loginUser("00");
        when(tokenService.getLoginUser(any())).thenReturn(admin);

        filter.doFilter(request, response, chain);

        assertEquals(200, response.getStatus());
        assertNotNull(chain.getRequest());
        assertNotNull(SecurityUtils.getAuthentication());
        assertEquals(admin, SecurityUtils.getAuthentication().getPrincipal());
        verify(tokenService).verifyToken(admin);
    }

    @Test
    @DisplayName("无 Token 请求直接放行（由后续授权规则拦截）")
    void noToken_passesThroughWithoutAuthentication() throws Exception {
        MockHttpServletRequest request = request("/repairshop/station/list");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        when(tokenService.getLoginUser(any())).thenReturn(null);

        filter.doFilter(request, response, chain);

        assertEquals(200, response.getStatus());
        assertNotNull(chain.getRequest());
        assertNull(SecurityUtils.getAuthentication());
    }

    @Test
    @DisplayName("H5 路径不经过 JWT 过滤器（由 Controller 校验）")
    void h5Path_isSkippedByFilter() throws IOException, javax.servlet.ServletException {
        MockHttpServletRequest request = request("/h5/workOrder/my");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        filter.doFilter(request, response, chain);

        // shouldNotFilter 返回 true，直接走后续链，不去查 Token
        verify(tokenService, never()).getLoginUser(any());
        assertNotNull(chain.getRequest());
        assertNull(SecurityUtils.getAuthentication());
    }
}
