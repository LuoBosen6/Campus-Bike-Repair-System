package com.zxtk.system.service;


import java.util.Map;

/**
 * 外部接口调用
 */
public interface IRemoteService {
    boolean sendWechat(String content, String sendUserId, String sendUserName, String accepterUserId, String accepterUserName);

    boolean sendIdCardMessageWechat( String sendUserId, String sendUserName, String accepterUserId, String accepterUserName, Map<String, String> textContent);



    boolean sendXiaoChenxuMessageWechat( String sendUserId, String sendUserName, String accepterUserId, String accepterUserName, Map<String, Object> textContent);
}





