package com.zxtk.system.service.impl;

import com.zxtk.common.core.redis.RedisCache;
import com.zxtk.common.utils.SmsUtils;
import com.zxtk.system.service.SmsService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.util.concurrent.TimeUnit;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.system.service.impl
 * @className: SmsServiceImpl
 * @author: liuyong
 * @description:
 * @date: 2026/1/12 10:15
 * @version: 1.0
 */
@Service
@Slf4j
public class SmsServiceImpl implements SmsService {

    private static final String CODE_KEY_PREFIX = "phone:code:";
    private static final String FAIL_KEY_PREFIX = "phone:code:fail:";
    private static final String LOCK_KEY_PREFIX = "phone:code:lock:";
    private static final String SEND_KEY_PREFIX = "phone:sms:send:";

    /** 连续校验失败达到该次数即作废验证码并短时锁定手机号 */
    private static final int MAX_FAIL_TIMES = 5;
    /** 锁定时长（分钟） */
    private static final int LOCK_MINUTES = 10;
    /** 同一手机号两次发送的最小间隔（秒），防止短信轰炸 */
    private static final int SEND_INTERVAL_SECONDS = 60;

    @Autowired
    private RedisCache redisCache;

    @Value("${zxtk.redisTimeOut}")
    private Integer redisTimeOut;

    @Override
    public Boolean sendVerificationCode(String phone) {
        if (isLocked(phone)) {
            log.warn("手机号 {} 处于验证码锁定窗口，拒绝发送", maskPhone(phone));
            return false;
        }
        if (redisCache.getCacheObject(SEND_KEY_PREFIX + phone) != null) {
            log.warn("手机号 {} 发送过于频繁，请 {} 秒后再试", maskPhone(phone), SEND_INTERVAL_SECONDS);
            return false;
        }

        String code = SmsUtils.generateVerificationCode();
        boolean sent;
        if (!SmsUtils.isCredentialConfigured()) {
            // demo 模式：未配置阿里云 AK/SK 时不抛异常、不发空凭据请求，
            // 仅把验证码打印到后端控制台，演示者据此完成 H5 学生登录。
            log.warn("【Demo 短信模式】手机号 {} 的验证码为 {}（未配置阿里云短信 AK/SK，验证码仅打印到控制台）",
                    maskPhone(phone), code);
            sent = true;
        } else {
            try {
                sent = Boolean.TRUE.equals(SmsUtils.sendSms(phone, code));
            } catch (Exception e) {
                log.error("短信发送失败: {}", e.getMessage());
                return false;
            }
        }

        if (sent) {
            // 有效期沿用 zxtk.redisTimeOut；不重置失败计数，避免通过重复发送刷掉锁定阈值
            redisCache.setCacheObject(CODE_KEY_PREFIX + phone, code, redisTimeOut, TimeUnit.MILLISECONDS);
            redisCache.setCacheObject(SEND_KEY_PREFIX + phone, "1", SEND_INTERVAL_SECONDS, TimeUnit.SECONDS);
        }
        return sent;
    }

    @Override
    public Boolean checkVerificationCode(String phone, String code) {
        if (code == null || code.trim().isEmpty() || isLocked(phone)) {
            return false;
        }
        String key = CODE_KEY_PREFIX + phone;
        String storedCode = redisCache.getCacheObject(key);
        if (storedCode != null && storedCode.equals(code.trim())) {
            redisCache.deleteObject(key);
            redisCache.deleteObject(FAIL_KEY_PREFIX + phone);
            return true;
        }

        // H5-03：失败累计到阈值即作废验证码并锁定，防止 6 位验证码被并发穷举。
        String failKey = FAIL_KEY_PREFIX + phone;
        int count = readFailCount(failKey) + 1;
        if (count >= MAX_FAIL_TIMES) {
            redisCache.deleteObject(key);
            redisCache.setCacheObject(LOCK_KEY_PREFIX + phone, "1", LOCK_MINUTES, TimeUnit.MINUTES);
            redisCache.deleteObject(failKey);
            log.warn("手机号 {} 验证码连续输错次数过多，验证码已作废并锁定 {} 分钟", maskPhone(phone), LOCK_MINUTES);
        } else {
            // TTL 与验证码窗口对齐，窗口结束后计数自动失效
            long ttlSeconds = Math.max(1L, redisTimeOut / 1000L);
            redisCache.setCacheObject(failKey, String.valueOf(count), (int) ttlSeconds, TimeUnit.SECONDS);
        }
        return false;
    }

    private boolean isLocked(String phone) {
        return redisCache.getCacheObject(LOCK_KEY_PREFIX + phone) != null;
    }

    private int readFailCount(String failKey) {
        Object value = redisCache.getCacheObject(failKey);
        if (value == null) {
            return 0;
        }
        try {
            return Integer.parseInt(String.valueOf(value));
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private static String maskPhone(String phone) {
        if (phone == null || phone.length() < 7) {
            return "***";
        }
        return phone.substring(0, 3) + "****" + phone.substring(phone.length() - 4);
    }
}
