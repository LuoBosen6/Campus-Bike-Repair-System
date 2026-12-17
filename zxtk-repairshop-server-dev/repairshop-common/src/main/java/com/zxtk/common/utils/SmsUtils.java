package com.zxtk.common.utils;

import com.aliyun.credentials.models.Config;
import com.aliyun.tea.*;

import java.security.SecureRandom;


/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.common.utils
 * @className: SmsUtils
 * @author: liuyong
 * @description:
 * @date: 2026/1/8 14:45
 * @version: 1.0
 */
public class SmsUtils {

    public static com.aliyun.dysmsapi20170525.Client createClient() throws Exception {
        // 工程代码建议使用更安全的无AK方式，凭据配置方式请参见：https://help.aliyun.com/document_detail/378657.html。
        Config credentialConfig = new Config();
        credentialConfig.setType("access_key");
        // 必填参数：AccessKey 从运行环境读取（环境变量优先，其次 JVM 启动参数），不要写进代码或提交到仓库
        credentialConfig.setAccessKeyId(requiredEnv("ALIYUN_SMS_ACCESS_KEY_ID"));
        credentialConfig.setAccessKeySecret(requiredEnv("ALIYUN_SMS_ACCESS_KEY_SECRET"));


        com.aliyun.credentials.Client credential = new com.aliyun.credentials.Client(credentialConfig);
        com.aliyun.teaopenapi.models.Config config = new com.aliyun.teaopenapi.models.Config().setCredential(credential);
        // Endpoint 请参考 https://api.aliyun.com/product/Dysmsapi
        config.endpoint = "dysmsapi.aliyuncs.com";
        return new com.aliyun.dysmsapi20170525.Client(config);
    }

    /**
     * 读取必需的运行环境配置：优先环境变量，其次 JVM 系统属性（-Dkey=value）。
     * 缺失时直接抛错，避免用空凭据去调接口后难以定位失败原因。
     */
    private static String requiredEnv(String key) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(key);
        }
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("未配置 " + key + "，请在运行环境的环境变量（或 JVM 参数）中设置后再启动");
        }
        return value.trim();
    }

    public static Boolean sendSms(String phone, String code) throws Exception {


        com.aliyun.dysmsapi20170525.Client client = SmsUtils.createClient();
        com.aliyun.dysmsapi20170525.models.SendSmsRequest sendSmsRequest = new com.aliyun.dysmsapi20170525.models.SendSmsRequest().setSignName("智迅腾科").setTemplateCode("SMS_500635228").setPhoneNumbers(phone).setTemplateParam("{\"code\":\"" + code + "\"}");
        com.aliyun.teautil.models.RuntimeOptions runtime = new com.aliyun.teautil.models.RuntimeOptions();
        try {
            com.aliyun.dysmsapi20170525.models.SendSmsResponse resp = client.sendSmsWithOptions(sendSmsRequest, runtime);
            System.out.println(new com.google.gson.Gson().toJson(resp));
            return true;
        } catch (TeaException error) {
            // 此处仅做打印展示，请谨慎对待异常处理，在工程项目中切勿直接忽略异常。
            // 错误 message
            System.out.println(error.getMessage());
            // 诊断地址
            System.out.println(error.getData().get("Recommend"));
            return false;
        } catch (Exception _error) {
            TeaException error = new TeaException(_error.getMessage(), _error);
            // 此处仅做打印展示，请谨慎对待异常处理，在工程项目中切勿直接忽略异常。
            // 错误 message
            System.out.println(error.getMessage());
            // 诊断地址
            System.out.println(error.getData().get("Recommend"));
            return false;
        }

    }

    /** 验证码改为 6 位并使用 SecureRandom，避免 4 位数字被短时间穷举。 */
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    public static String generateVerificationCode() {
        int code = 100000 + SECURE_RANDOM.nextInt(900000); // 100000-999999
        return String.valueOf(code);
    }

    /**
     * 短信 AK/SK 是否已配置。未配置时调用方应进入 demo 模式（验证码打印到日志），
     * 而不是用空凭据去请求阿里云接口。
     */
    public static boolean isCredentialConfigured() {
        return hasConfig("ALIYUN_SMS_ACCESS_KEY_ID") && hasConfig("ALIYUN_SMS_ACCESS_KEY_SECRET");
    }

    private static boolean hasConfig(String key) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(key);
        }
        return value != null && !value.trim().isEmpty();
    }

    public static void main(String[] args_) throws Exception {

        // 手机号从命令行传入，避免把真实号码写进仓库；用法：java com.zxtk.common.utils.SmsUtils <手机号>
        if (args_ == null || args_.length == 0) {
            System.out.println("用法: java com.zxtk.common.utils.SmsUtils <手机号>");
            return;
        }
        com.aliyun.dysmsapi20170525.Client client = SmsUtils.createClient();
        com.aliyun.dysmsapi20170525.models.SendSmsRequest sendSmsRequest = new com.aliyun.dysmsapi20170525.models.SendSmsRequest().setSignName("智迅腾科").setTemplateCode("SMS_500635228").setPhoneNumbers(args_[0]).setTemplateParam("{\"code\":\"3265\"}");
        com.aliyun.teautil.models.RuntimeOptions runtime = new com.aliyun.teautil.models.RuntimeOptions();
        try {
            com.aliyun.dysmsapi20170525.models.SendSmsResponse resp = client.sendSmsWithOptions(sendSmsRequest, runtime);
            System.out.println(new com.google.gson.Gson().toJson(resp));
        } catch (TeaException error) {
            // 此处仅做打印展示，请谨慎对待异常处理，在工程项目中切勿直接忽略异常。
            // 错误 message
            System.out.println(error.getMessage());
            // 诊断地址
            System.out.println(error.getData().get("Recommend"));
        } catch (Exception _error) {
            TeaException error = new TeaException(_error.getMessage(), _error);
            // 此处仅做打印展示，请谨慎对待异常处理，在工程项目中切勿直接忽略异常。
            // 错误 message
            System.out.println(error.getMessage());
            // 诊断地址
            System.out.println(error.getData().get("Recommend"));
        }
    }
}
