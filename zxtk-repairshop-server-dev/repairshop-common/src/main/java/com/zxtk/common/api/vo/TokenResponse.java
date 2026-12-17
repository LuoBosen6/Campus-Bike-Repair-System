package com.zxtk.common.api.vo;

import lombok.Data;
import lombok.experimental.Accessors;

/**
 * 调用获取token接口返回值 类
 */
@Data
@Accessors(chain = true)
public class TokenResponse {
    private Integer errcode;
    private String errmsg;
    private String access_token;
    private Integer expires_in;
}
