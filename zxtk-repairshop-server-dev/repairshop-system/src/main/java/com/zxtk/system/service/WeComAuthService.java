package com.zxtk.system.service;

import java.util.Map;

public interface WeComAuthService {

    String getUserIdByCode(String code);

    Map getUserInfo(String userId);

    Boolean sendMessage(String userIds, String context);

    void sendWeChatMessage(String userIds, String context);

    /**
     * @param userIds
     * @param hashMap url title1  desc  title2   quote_text
     * @param type    1 去审批 2 去查看
     */
    void sendWeChatMessageTemplate(String userIds, Map hashMap, Integer type);

    String getUserIdByCodeType(String code, String type);
}
