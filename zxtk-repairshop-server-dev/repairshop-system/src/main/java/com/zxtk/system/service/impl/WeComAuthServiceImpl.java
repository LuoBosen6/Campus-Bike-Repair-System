package com.zxtk.system.service.impl;


import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONObject;
import com.zxtk.common.core.redis.RedisCache;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.domain.dto.RootDTO;
import com.zxtk.system.domain.dto.Text;
import com.zxtk.system.service.WeComAuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

@Service
public class WeComAuthServiceImpl implements WeComAuthService {
    @Value("${vehicles.query.corpId}")
    private String corpId;

    @Value("${vehicles.query.secret}")
    private String secret;

    @Value("${vehicles.query.corpId2}")
    private String corpId2;

    @Value("${vehicles.query.secret2}")
    private String secret2;

    @Value("${vehicles.query.agentId}")
    private Integer agentId;

    @Value("${vehicles.query.urlUserInfo}")
    private String urlUserInfo;

    @Autowired
    private RedisCache redisCache;


    private final String accessTokenKeySendMessage = "clockinwmsTokenKeySendMessage";


    /*public WeComAuthServiceImpl(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }
*/

    /**
     * 根据code获取用户信息
     *
     * @param code 企业微信前端传递的code
     * @return 用户ID或错误信息
     */
    @Override
    public String getUserIdByCode(String code) {
        // 1. 获取access_token
        String accessToken = getWXaccessToken();

        // 2. 调用企业微信API获取用户信息
        String url = String.format("https://qyapi.weixin.qq.com/cgi-bin/auth/getuserinfo?access_token=%s&code=%s",
                accessToken, code);

        String userId = getWXUserId(accessToken, code);

        System.out.println("==========userid" + userId);

        return userId;
    }

    /**
     * 获取企业微信access_token
     */
    private String getAccessToken() {

        String accessToken = redisCache.getCacheObject(accessTokenKeySendMessage);

        if (StringUtils.isEmpty(accessToken)) {

            String url2 = String.format("https://qyapi.weixin.qq.com/cgi-bin/gettoken?corpid=%s&corpsecret=%s",
                    corpId, secret);
            //restTemplate.get

            // String response = restTemplate.getForObject(url, String.class);
            StringBuilder response = null;
            try {
                //注意修改公司id 和 sso应用
                URL url = new URL(url2);
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("GET");
                conn.connect();

                int responseCode = conn.getResponseCode();
                System.out.println("Response Code : " + responseCode);

                BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                String inputLine;
                response = new StringBuilder();

                while ((inputLine = in.readLine()) != null) {
                    response.append(inputLine);
                }
                in.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
            String data = response.toString();
            System.out.println("Response: " + data);


            JSONObject result = JSON.parseObject(data);

            Integer errcode = result.getInteger("errcode");
            if (errcode != null && errcode != 0) {
                throw new RuntimeException("获取access_token失败: " + result.getString("errmsg"));
            }

            accessToken = result.getString("access_token");
            redisCache.setCacheObject(accessTokenKeySendMessage, accessToken, 110, TimeUnit.MINUTES);
        }


        return accessToken;
    }


    private String getWXUserId(String accesstoken, String wxCode) {
        if (null == accesstoken || accesstoken.length() == 0) {
            return null;
        }
        if (null == wxCode || wxCode.length() == 0) {
            return null;
        }
        StringBuilder response = null;
        try {
            //注意修改公司id 和 sso应用
            URL url = new URL("https://qyapi.weixin.qq.com/cgi-bin/auth/getuserinfo?access_token=" + accesstoken + "&code=" + wxCode);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.connect();

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);
        String accessToken = null;

        if (null != data && data.length() > 0) {
            JSONObject jsonObject = JSON.parseObject(data);
            if (null != jsonObject) {
                accessToken = jsonObject.getString("userid");
                if (null != accessToken && accessToken.length() > 0) {

                    return accessToken;
                }
            }
        }
        return null;
    }


    private String getWXaccessToken() {
        StringBuilder response = null;
        //todo 需要存redis 后续优化
        String url1 = String.format("https://qyapi.weixin.qq.com/cgi-bin/gettoken?corpid=%s&corpsecret=%s",
                corpId, secret);
        try {
            //注意修改公司id 和 sso应用
            URL url = new URL(url1);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.connect();

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);
        String accessToken = null;

        if (null != data && data.length() > 0) {
            JSONObject jsonObject = JSON.parseObject(data);
            if (null != jsonObject) {
                accessToken = jsonObject.getString("access_token");
                if (null != accessToken && accessToken.length() > 0) {

                    return accessToken;
                }
            }
        }
        return null;
    }

    private String getWXaccessToken2() {
        StringBuilder response = null;
        //todo 需要存redis 后续优化
        String url1 = String.format("https://qyapi.weixin.qq.com/cgi-bin/gettoken?corpid=%s&corpsecret=%s",
                corpId2, secret2);
        try {
            //注意修改公司id 和 sso应用
            URL url = new URL(url1);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.connect();

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);
        String accessToken = null;

        if (null != data && data.length() > 0) {
            JSONObject jsonObject = JSON.parseObject(data);
            if (null != jsonObject) {
                accessToken = jsonObject.getString("access_token");
                if (null != accessToken && accessToken.length() > 0) {

                    return accessToken;
                }
            }
        }
        return null;
    }


    @Override
    public Map getUserInfo(String userId) {

        if (null == userId || userId.length() == 0) {
            return null;
        }

        System.out.println("#################" + userId + "#########################");
        StringBuilder response = null;
        try {
            //注意修改公司id 和 sso应用
            //URL url = new URL("http://10.190.20.33:8080/enterprisewechat/info?accessToken=<token>&userId=" + userId);
            //注意修改公司id 和 sso应用
            URL url = new URL(urlUserInfo + "&userId=" + userId);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.connect();

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);

        Map userInfo = null;

        if (null != data && data.length() > 0) {
            JSONObject jsonObject = JSON.parseObject(data);
            if (null != jsonObject) {
                JSONObject jsonObject1 = jsonObject.getJSONObject("data");
                if (null != jsonObject1) {
                    userInfo = new HashMap();
                    userInfo.put("name", jsonObject1.getString("name"));
                    userInfo.put("orgname", jsonObject1.getString("orgname"));
                    userInfo.put("phone", jsonObject1.getString("phone"));
                    userInfo.put("userid", jsonObject1.getString("userid"));
                    userInfo.put("utype", jsonObject1.getString("utype"));
                    userInfo.put("utypename", jsonObject1.getString("utypename"));
                    userInfo.put("enable", jsonObject1.getString("enable"));
                    userInfo.put("gxh", jsonObject1.getString("gxh"));
                }

            }
        }

        return userInfo;

    }

    @Override
    public Boolean sendMessage(String userIds, String context) {
        StringBuilder response = null;
        String accresstoken = getWXaccessToken();
        //String url1 = "https://qyapi.weixin.qq.com/cgi-bin/department/list?access_token=" + accresstoken + "&id=";
        String url1 = "https://qyapi.weixin.qq.com/cgi-bin/message/send?access_token=" + accresstoken;
        try {
            //注意修改公司id 和 sso应用
            URL url = new URL(url1);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true); // 启用输出流以发送数据
            conn.connect();

            try (OutputStream os = conn.getOutputStream()) {
                Map message = new HashMap(16);
                Map messageText = new HashMap(16);
                messageText.put("content", "你的快递已到，请携带工卡前往邮件中心领取。\n出发前可查看<a href=\"https://work.weixin.qq.com\">邮件中心视频实况</a>，聪明避开排队。");

                // 接收人取方法入参 userIds，避免把真实手机号写进仓库（原先这里写死了调试号码，入参被忽略）
                message.put("touser", userIds);
                message.put("toparty", null);
                message.put("totag", null);
                message.put("msgtype", "text");
                message.put("agentid", 1000011);
                message.put("text", messageText);
                message.put("safe", 0);
                message.put("enable_id_trans", 0);
                message.put("enable_duplicate_check", 0);
                message.put("duplicate_check_interval", 1800);

                String data = JSONObject.toJSONString(message);
                byte[] outputInBytes = data.getBytes(StandardCharsets.UTF_8); // 使用UTF-8编码发送数据
                os.write(outputInBytes); // 写入数据到输出流中
            } catch (IOException e) {
                System.out.println("Error writing to POST request: " + e.getMessage());
            } finally { // 确保释放连接资源，无论是否发生异常都能执行关闭操作。
                conn.disconnect(); // 断开连接，释放资源。重要！避免资源泄露。
            }

            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();

            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);
        String accessToken = null;


        return null;
    }


    /**
     * 班车取消发送企微消息通知
     *
     * @param
     */
    @Override
    public void sendWeChatMessage(String userIds, String context) {

        RootDTO rootDTO = new RootDTO();
        Text text = new Text();
        text.setContent(context);
        rootDTO.setText(text);
        rootDTO.setTouser(userIds);
        rootDTO.setMsgtype("text");
        rootDTO.setAgentid(agentId);
        String jsonInput = JSONObject.toJSONString(rootDTO);
        sendWeChat(jsonInput);


    }

    /**
     * @param userIds
     * @param hashMap url title1  desc  title2   quote_text
     * @param type    1 去审批 2 去查看
     */
    @Override
    public void sendWeChatMessageTemplate(String userIds, Map hashMap, Integer type) {

        RootDTO rootDTO = new RootDTO();

        rootDTO.setTouser(userIds);
        rootDTO.setMsgtype("template_card");
        rootDTO.setAgentid(agentId);

        hashMap.put("card_type", "text_notice");
        Map hashMap2 = new HashMap(16);
        hashMap2.put("title", hashMap.get("title1"));
        hashMap2.put("desc", hashMap.get("desc"));
        hashMap.put("main_title", hashMap2);

       /* Map hashMap3 = new HashMap(16);
        hashMap3.put("type", 1);
        hashMap3.put("url", hashMap.get("url"));
        hashMap3.put("title", hashMap.get("title2"));
        hashMap3.put("quote_text", hashMap.get("quote_text"));
        hashMap.put("quote_area", hashMap3);*/

        List list = new LinkedList();
        Map hashMap4 = new HashMap(16);
        hashMap4.put("title", "去审批");
        if (2 == type) {
            hashMap4.put("title", "去查看");
        }
        hashMap4.put("type", 1);
        hashMap4.put("url", hashMap.get("url"));
        list.add(hashMap4);
        hashMap.put("jump_list", list);

        Map hashMap5 = new HashMap(16);
        hashMap5.put("type", 1);
        hashMap5.put("url", hashMap.get("url"));
        hashMap.put("card_action", hashMap5);

        rootDTO.setTemplate_card(hashMap);
        String jsonInput = JSONObject.toJSONString(rootDTO);
        sendWeChat(jsonInput);


    }

    @Override
    public String getUserIdByCodeType(String code, String type) {
        // 1. 获取access_token
        String accessToken = null;

        if ("wmsUser".equals(type)) {

            accessToken = getWXaccessToken();

        }
        if ("wms".equals(type)) {
            accessToken = getWXaccessToken2();
        }

        // 2. 调用企业微信API获取用户信息
        String url = String.format("https://qyapi.weixin.qq.com/cgi-bin/auth/getuserinfo?access_token=%s&code=%s",
                accessToken, code);
        String userId = getWXUserId(accessToken, code);
        System.out.println("==========userid" + userId);

        return userId;
    }

    private void sendWeChat(String jsonInput) {
        StringBuilder response = null;
        String accessToken = getAccessToken();
        String urlWeChat = "https://qyapi.weixin.qq.com/cgi-bin/message/send?access_token=" + accessToken;

        try {
            //注意修改公司id 和 sso应用
            URL url = new URL(urlWeChat);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true); // 启用输出流以发送数据
            conn.connect();

            try (OutputStream os = conn.getOutputStream()) {

                byte[] outputInBytes = jsonInput.getBytes(StandardCharsets.UTF_8); // 使用UTF-8编码发送数据
                os.write(outputInBytes); // 写入数据到输出流中
            } catch (IOException e) {
                System.out.println("Error writing to POST request: " + e.getMessage());
            } finally { // 确保释放连接资源，无论是否发生异常都能执行关闭操作。
                conn.disconnect(); // 断开连接，释放资源。重要！避免资源泄露。
            }
            int responseCode = conn.getResponseCode();
            System.out.println("Response Code : " + responseCode);

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            response = new StringBuilder();
            while ((inputLine = in.readLine()) != null) {
                response.append(inputLine);
            }
            in.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 输出响应结果
        String data = response.toString();
        System.out.println("Response: " + data);

    }

}
