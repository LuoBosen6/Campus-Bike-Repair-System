package com.zxtk.system.service.impl;

import com.zxtk.common.core.redis.RedisCache;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * 短信验证码防穷举测试。
 *
 * <p>使用内存 Map 模拟 Redis（替代 RedisCache），验证：验证码校验成功后作废、连续失败达到阈值后
 * 锁定手机号、空验证码不参与计数、发送频控与锁定期间拒绝发送。</p>
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class SmsServiceImplTest {

    private final Map<String, Object> store = new HashMap<>();
    private SmsServiceImpl smsService;

    private static final String PHONE = "13800000000";
    private static final String CODE_KEY = "phone:code:" + PHONE;
    private static final String FAIL_KEY = "phone:code:fail:" + PHONE;
    private static final String LOCK_KEY = "phone:code:lock:" + PHONE;
    private static final String SEND_KEY = "phone:sms:send:" + PHONE;

    @BeforeEach
    void setUp() {
        store.clear();
        // 用内存 Map 替换 RedisCache，避免依赖真实 Redis
        RedisCache fakeRedis = new InMemoryRedisCache(store);
        smsService = new SmsServiceImpl();
        ReflectionTestUtils.setField(smsService, "redisCache", fakeRedis);
        ReflectionTestUtils.setField(smsService, "redisTimeOut", 600000);
    }

    @Test
    @DisplayName("验证码正确时校验通过并立即作废（一次性使用）")
    void checkVerificationCode_correctCode_passesAndInvalidates() {
        store.put(CODE_KEY, "123456");

        assertTrue(smsService.checkVerificationCode(PHONE, "123456"));
        assertFalse(store.containsKey(CODE_KEY), "验证码应被作废，防止重放");
    }

    @Test
    @DisplayName("连续 5 次输错后验证码作废并锁定手机号")
    void checkVerificationCode_tooManyFailures_locksPhone() {
        store.put(CODE_KEY, "123456");

        for (int i = 0; i < 5; i++) {
            assertFalse(smsService.checkVerificationCode(PHONE, "000000"));
        }

        assertTrue(store.containsKey(LOCK_KEY), "第 5 次失败后应写入锁定标记");
        assertFalse(store.containsKey(CODE_KEY), "验证码应被作废");
        assertFalse(smsService.checkVerificationCode(PHONE, "123456"),
                "锁定期间即使输入正确验证码也应拒绝");
    }

    @Test
    @DisplayName("失败未达到阈值时不会锁定，正确验证码仍可通过")
    void checkVerificationCode_belowThreshold_notLocked() {
        store.put(CODE_KEY, "123456");

        for (int i = 0; i < 4; i++) {
            assertFalse(smsService.checkVerificationCode(PHONE, "000000"));
        }
        assertFalse(store.containsKey(LOCK_KEY));
        assertTrue(smsService.checkVerificationCode(PHONE, "123456"));
    }

    @Test
    @DisplayName("空验证码直接拒绝，不写入失败计数")
    void checkVerificationCode_blankCode_rejectedWithoutCounting() {
        store.put(CODE_KEY, "123456");

        assertFalse(smsService.checkVerificationCode(PHONE, "   "));
        assertFalse(store.containsKey(FAIL_KEY));

        assertTrue(smsService.checkVerificationCode(PHONE, "123456"));
    }

    @Test
    @DisplayName("未配置短信凭据时进入 demo 模式：验证码写入缓存并返回发送成功")
    void sendVerificationCode_demoMode_writesCodeToCache() {
        assertTrue(smsService.sendVerificationCode(PHONE));
        assertTrue(store.containsKey(CODE_KEY), "demo 模式应把验证码写入缓存供校验");
        assertTrue(store.containsKey(SEND_KEY), "应写入 60 秒发送频控标记");
    }

    @Test
    @DisplayName("同一手机号 60 秒内重复发送被频控拒绝")
    void sendVerificationCode_tooFrequent_rejected() {
        store.put(SEND_KEY, "1");

        assertFalse(smsService.sendVerificationCode(PHONE));
    }

    @Test
    @DisplayName("验证码锁定的手机号不能继续发送短信")
    void sendVerificationCode_lockedPhone_rejected() {
        store.put(LOCK_KEY, "1");

        assertFalse(smsService.sendVerificationCode(PHONE));
    }

    /** 内存版 RedisCache：仅覆盖 SmsServiceImpl 用到的方法，不关心 TTL。 */
    private static class InMemoryRedisCache extends RedisCache {
        private final Map<String, Object> store;

        InMemoryRedisCache(Map<String, Object> store) {
            this.store = store;
        }

        @Override
        public <T> void setCacheObject(String key, T value) {
            store.put(key, value);
        }

        @Override
        public <T> void setCacheObject(String key, T value, Integer timeout, TimeUnit timeUnit) {
            store.put(key, value);
        }

        @Override
        @SuppressWarnings("unchecked")
        public <T> T getCacheObject(String key) {
            return (T) store.get(key);
        }

        @Override
        public boolean deleteObject(String key) {
            store.remove(key);
            return true;
        }
    }
}
