package com.zxtk.common.constant;

/**
 * 客户端 API 路径常量
 * <p>管理端沿用原有路径（/system、/userLogin 等）；H5 端使用独立前缀。</p>
 */
public class ClientApiConstants {

    /** 网关/Nginx 统一 API 前缀 */
    public static final String API_GATEWAY_PREFIX = "/repairshop-api";

    /** H5 端接口前缀 */
    public static final String H5_PREFIX = "/h5";

    /**
     * Spring Security 完全放行的客户端路径（含网关前缀变体）
     */
    public static final String[] PUBLIC_CLIENT_PATTERNS = {
            H5_PREFIX + "/**",
            API_GATEWAY_PREFIX + H5_PREFIX + "/**"
    };

    private ClientApiConstants() {
    }

    /**
     * 是否为 H5 端公开接口（无需管理端 Token）
     */
    public static boolean isPublicClientPath(String requestUri, String contextPath) {
        if (requestUri == null || requestUri.isEmpty()) {
            return false;
        }
        String path = requestUri;
        if (contextPath != null && !contextPath.isEmpty() && path.startsWith(contextPath)) {
            path = path.substring(contextPath.length());
        }
        if (path.startsWith(API_GATEWAY_PREFIX)) {
            path = path.substring(API_GATEWAY_PREFIX.length());
            if (path.isEmpty()) {
                path = "/";
            }
        }
        return path.startsWith(H5_PREFIX + "/") || path.equals(H5_PREFIX);
    }
}
