package com.zxtk.system.service;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.system.service
 * @className: sms
 * @author: liuyong
 * @description:
 * @date: 2026/1/12 10:14
 * @version: 1.0
 */
public interface SmsService {

    /**
     * @param
     * @return
     * @throws
     * @author liuyong
     * @version 1.0
     * @deprecation 发送手机验证码
     * @date
     */
    Boolean sendVerificationCode(String phone);

    /**
     * @param
     * @return
     * @throws
     * @author liuyong
     * @version 1.0
     * @deprecation 手机验证码校验
     * @date
     */
    Boolean checkVerificationCode(String phone, String code);
}
