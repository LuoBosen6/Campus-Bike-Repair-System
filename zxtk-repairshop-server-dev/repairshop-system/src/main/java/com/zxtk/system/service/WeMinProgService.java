package com.zxtk.system.service;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.system.service
 * @className: WeMinProgService
 * @author: liuyong
 * @description: 微信小程序服务
 * @date: 2026/1/22 13:50
 * @version: 1.0
 */
public interface WeMinProgService {
    String getAccessToken(String jsonInput);

    String generateQRCode(String accessToken, String page, String type, String userId);
}
