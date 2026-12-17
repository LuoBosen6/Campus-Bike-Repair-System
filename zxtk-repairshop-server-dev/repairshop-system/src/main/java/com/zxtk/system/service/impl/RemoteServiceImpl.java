package com.zxtk.system.service.impl;
import com.alibaba.fastjson2.JSON;
import com.dtflys.forest.http.ForestResponse;
import com.zxtk.common.api.ApiService;
import com.zxtk.common.api.ApiUrl;
import com.zxtk.common.api.vo.SendMsgResponse;
import com.zxtk.common.api.vo.TokenResponse;
import com.zxtk.common.constant.Constants;
import com.zxtk.common.core.redis.RedisCache;
import com.zxtk.common.utils.DateUtils;
import com.zxtk.system.service.IRemoteService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * 调用远端接口实现类
 */
@Service
@Slf4j
public class RemoteServiceImpl implements IRemoteService {
    @Value("${vehicles.query.corpId}")
    private String corpId;

    @Value("${vehicles.query.secret}")
    private String secret;


    @Value("${vehicles.query.agentId}")
    private Integer agentId;



    @Value("${vehicles.query.corpId2}")
    private String corpId2;

    @Value("${vehicles.query.secret2}")
    private String secret2;


    @Value("${vehicles.query.agentId2}")
    private Integer agentId2;



    @Value("${vehicles.query.urlUserInfo}")
    private String urlUserInfo;


    @Autowired
    private RedisCache redisCache;
    @Resource
    private ApiService apiService;


    @Override
    public boolean sendWechat(String content, String sendUserId, String sendUserName, String accepterUserId, String accepterUserName) {
        String type = "Library:";
        log.info("开始发送微信消息--------------------------------");
        ApiUrl apiUrl = getApiUrl();
        log.info("获取到的API配置信息: {}", apiUrl);
        log.info("userIds: {}", accepterUserId);
        log.info("type: {}", type);
        String accessToken = "";
        if (redisCache.checkKeyExists(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN)) {
            accessToken = redisCache.getCacheObject(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN);
        } else {
            accessToken = getWxAccessToken(apiUrl);
            redisCache.saveData(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN, accessToken, 110L, TimeUnit.MINUTES);
        }
        // 构建消息内容Map
        Map<String, Object> message = buildWechatTextMessage(accepterUserId, content, agentId);
        // 调用Forest接口发送请求
        log.info("发送微信消息开始--------------------------------");
        ForestResponse<String> response = apiService.sendWechatMessage(accessToken, message);
        log.info("发送消息 - 状态码: {}", response.getStatusCode());
        log.info("发送消息 - 响应体: {}", response.getResult());
        log.info("发送消息 - 响应内容: {}", response.getContent());
        SendMsgResponse result = JSON.parseObject(response.getResult(), SendMsgResponse.class);
        log.info("发送微信消息结束--------------------------------");
        //消息持久化

        return (result.getErrmsg().equals("ok") && 0 == 1) ? true : false;
    }

    public boolean sendWechat(String content, String userIds) {
        ApiUrl apiUrl = getApiUrl();
        String type = "ClockIn:";
        log.info("开始发送微信消息--------------------------------");
        log.info("userIds: {}", userIds);
        log.info("type: {}", type);
        String accessToken = "";
        if (redisCache.checkKeyExists(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN)) {
            accessToken = redisCache.getCacheObject(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN);
        } else {
            accessToken = getWxAccessToken(apiUrl);
            redisCache.saveData(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN, accessToken, 110L, TimeUnit.MINUTES);
        }
        // 构建消息内容Map
        Map<String, Object> message = buildWechatTextMessage(userIds, content, apiUrl.getAgentId());
        // 调用Forest接口发送请求
        log.info("发送微信消息开始--------------------------------");
        ForestResponse<String> response = apiService.sendWechatMessage(accessToken, message);
        log.info("发送消息 - 状态码: {}", response.getStatusCode());
        log.info("发送消息 - 响应体: {}", response.getResult());
        log.info("发送消息 - 响应内容: {}", response.getContent());
        SendMsgResponse result = JSON.parseObject(response.getResult(), SendMsgResponse.class);
        log.info("发送微信消息结束--------------------------------");
        return result.getErrmsg().equals("ok") ? true : false;
    }
    @Override
    public boolean sendIdCardMessageWechat( String sendUserId, String sendUserName, String accepterUserId, String accepterUserName, Map<String, String> textContent) {
        ApiUrl apiUrl = getApiUrl();
        String type = "ClockIn:";
        log.info("开始发送微信消息--------------------------------");
        log.info("userIds: {}", sendUserId);
        log.info("type: {}", type);
        String accessToken = "";
        if (redisCache.checkKeyExists(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN)) {
            accessToken = redisCache.getCacheObject(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN);
        } else {
            accessToken = getWxAccessToken(apiUrl);
            redisCache.saveData(type + Constants.ZXTK_CLOCK_IN_ACCESSTOKEN, accessToken, 110L, TimeUnit.MINUTES);
        }
        // 构建消息内容Map
        Map<String, Object> message = buildWechatIdcardMessage(accepterUserId, apiUrl.getAgentId(),textContent);
        // 调用Forest接口发送请求
        log.info("发送微信消息开始--------------------------------");
        ForestResponse<String> response = apiService.sendWechatMessage(accessToken, message);
        log.info("发送消息 - 状态码: {}", response.getStatusCode());
        log.info("发送消息 - 响应体: {}", response.getResult());
        log.info("发送消息 - 响应内容: {}", response.getContent());
        SendMsgResponse result = JSON.parseObject(response.getResult(), SendMsgResponse.class);
        log.info("发送微信消息结束--------------------------------");
        //消息持久化

        return (result.getErrmsg().equals("ok") && 0 == 1) ? true : false;
    }

    @Override
    public boolean sendXiaoChenxuMessageWechat(String sendUserId, String sendUserName, String accepterUserId, String accepterUserName, Map<String, Object> textContent) {
        ApiUrl apiUrl = new ApiUrl() ;
        apiUrl.setCorpId(corpId2);
        apiUrl.setSecret(secret2);
        apiUrl.setAgentId(agentId2);
        String type = "ClockIn:";
        log.info("开始发送微信消息--------------------------------");
        log.info("userIds: {}", sendUserId);
        log.info("type: {}", type);
        String accessToken = "";
        if (redisCache.checkKeyExists(type + Constants.ZXTK_CLOCK_IN_CLIENT_ACCESSTOKEN)) {
            accessToken = redisCache.getCacheObject(type + Constants.ZXTK_CLOCK_IN_CLIENT_ACCESSTOKEN);
        } else {
            accessToken = getWxAccessToken(apiUrl);
            redisCache.saveData(type + Constants.ZXTK_CLOCK_IN_CLIENT_ACCESSTOKEN, accessToken, 110L, TimeUnit.MINUTES);
        }
        // 构建消息内容Map
        Map<String, Object> message = buildXiaoChengXuMessage(accepterUserId, textContent);
        // 调用Forest接口发送请求
        log.info("发送微信消息开始--------------------------------");
        ForestResponse<String> response = apiService.sendWechatMessage(accessToken, message);
        log.info("发送消息 - 状态码: {}", response.getStatusCode());
        log.info("发送消息 - 响应体: {}", response.getResult());
        log.info("发送消息 - 响应内容: {}", response.getContent());
        SendMsgResponse result = JSON.parseObject(response.getResult(), SendMsgResponse.class);
        log.info("发送微信消息结束--------------------------------");
        //消息持久化

        return (result.getErrmsg().equals("ok") && 0 == 1) ? true : false;

    }
    public Map<String, Object> buildXiaoChengXuMessage(
            String userIds, Map<String, Object> textContent
    ) {
        // 构建文本内容子Map
        // 构建完整消息Map
        Map<String, Object> message = new HashMap<>(20);
        // 接收用户
        message.put("touser", userIds);
        message.put("toparty", "1|2");
        message.put("totag", "1|2");
        // 消息类型为文本
        message.put("msgtype", "miniprogram_notice");
        // 文本内容
        message.put("miniprogram_notice", textContent);
        // 不开启ID转换
        message.put("enable_id_trans", 0);
        // 不开启重复检查
        message.put("enable_duplicate_check", 0);
        // 重复检查间隔（秒）
        message.put("duplicate_check_interval", 1800);
        return message;
    }



    public Map<String, Object> buildWechatIdcardMessage(
            String userIds,  Integer agentId, Map<String, String> textContent
    ) {
        // 构建文本内容子Map
        // 构建完整消息Map
        Map<String, Object> message = new HashMap<>(8);
        // 接收用户
        message.put("touser", userIds);
        // 消息类型为文本
        message.put("msgtype", "textcard");
        // 应用ID
        message.put("agentid", Integer.valueOf(agentId));
        // 文本内容
        message.put("textcard", textContent);
        // 非保密消息（0=普通，1=保密）
        message.put("safe", 0);
        // 不开启ID转换
        message.put("enable_id_trans", 0);
        // 不开启重复检查
        message.put("enable_duplicate_check", 0);
        // 重复检查间隔（秒）
        message.put("duplicate_check_interval", 1800);
        return message;
    }



    public Map<String, Object> buildWechatTextMessage(String userIds, String content, Integer agentId) {
        // 构建文本内容子Map
        Map<String, String> textContent = new HashMap<>(1);
        textContent.put("content", content);
        // 构建完整消息Map
        Map<String, Object> message = new HashMap<>(8);
        // 接收用户
        message.put("touser", userIds);
        // 消息类型为文本
        message.put("msgtype", "text");
        // 应用ID
        message.put("agentid", Integer.valueOf(agentId));
        // 文本内容
        message.put("text", textContent);
        // 非保密消息（0=普通，1=保密）
        message.put("safe", 0);
        // 不开启ID转换
        message.put("enable_id_trans", 0);
        // 不开启重复检查
        message.put("enable_duplicate_check", 0);
        // 重复检查间隔（秒）
        message.put("duplicate_check_interval", 1800);
        return message;
    }


    public String getWxAccessToken(ApiUrl apiUrl) {
        log.info("获取Token开始---------------------------------");
        ForestResponse<String> response = apiService.getWxAccessToken(apiUrl.getCorpId(), apiUrl.getSecret());
        log.info("获取Token发送结果 - 状态码: {}", response.getStatusCode());
        log.info("获取Token发送结果 - 响应体: {}", response.getResult());
        log.info("获取Token发送结果 - 响应内容: {}", response.getContent());
        TokenResponse responseBody = JSON.parseObject(response.getResult(), TokenResponse.class);
        log.info("responseBody.getAccess_token() - 响应内容: {}", responseBody.getAccess_token());
        log.info("获取Token结束----------------------------------");
        return responseBody.getAccess_token();
    }

    public ApiUrl getApiUrl() {
        return new ApiUrl().setCorpId(corpId).setSecret(secret).setAgentId(agentId);
    }
}
