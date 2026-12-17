package com.zxtk.common.api;

import com.dtflys.forest.annotation.Get;
import com.dtflys.forest.annotation.JSONBody;
import com.dtflys.forest.annotation.Post;
import com.dtflys.forest.annotation.Var;
import com.dtflys.forest.http.ForestResponse;

import java.util.Map;

/**
 * 微信公众账号服务远程接口
 * @author: fw
 */
/**
 * 微信发送短信接口
 * @author: fw
 * @date: 2023/08/07
 * @description:
 * 1. 获取token
 */
public interface ApiService {
    @Post(
            url = "https://qyapi.weixin.qq.com/cgi-bin/message/send?access_token=${accessToken}",
            contentType = "application/json"
    )
    ForestResponse<String> sendWechatMessage(
            @Var("accessToken") String accessToken,
            @JSONBody Map<String, Object> message
    );

    /**
     * 获取Token
     * @param corpId 企业唯一标识
     * @param secret 应用唯一标识
     * @return
     */
    @Post(
            url = "https://qyapi.weixin.qq.com/cgi-bin/gettoken?corpid=${corpId}&corpsecret=${secret}",
            contentType = "application/json"
    )
    ForestResponse<String> getWxAccessToken(
            // 绑定到URL中的${corpId}
            @Var("corpId") String corpId,
            @Var("secret") String secret
    );



    /**
     * 通过微信code获取用户ID
     * 对应企业微信API：https://qyapi.weixin.qq.com/cgi-bin/auth/getuserinfo
     * @param accessToken 访问令牌
     * @param wxCode 微信授权code
     * @return ForestResponse<String> 响应结果，包含用户ID信息
     */
    @Get(
            url = "https://qyapi.weixin.qq.com/cgi-bin/auth/getuserinfo?access_token=${accessToken}&code=${wxCode}",
            contentType = "application/json"
    )
    ForestResponse<String> getWXUserId(
            @Var("accessToken") String accessToken,
            @Var("wxCode") String wxCode
    );



    /**
     * 获取用户详细信息
     *
     * @param urlUserInfo 包含访问令牌的用户信息接口基础URL
     * @param userId 用户ID
     * @return ForestResponse<String> 响应结果，包含用户详细信息
     */
    @Get(
            url = "${urlUserInfo}&userId=${userId}",
            contentType = "application/json"
    )
    ForestResponse<String> getUserInfo(
            @Var("urlUserInfo") String urlUserInfo,
            @Var("userId") String userId
    );
}
