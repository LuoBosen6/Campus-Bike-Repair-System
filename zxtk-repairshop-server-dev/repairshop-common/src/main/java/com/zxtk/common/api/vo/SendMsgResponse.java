package com.zxtk.common.api.vo;

import lombok.Data;
import lombok.experimental.Accessors;
/**
 * @author: fw
 * @date: 2022/8/12
 * @description:远程调用发送消息返回值
 */
@Data
@Accessors(chain = true)
public class SendMsgResponse {
    private Integer errcode;
    private String errmsg;
    private String msgid;
    private String access_token;
}
