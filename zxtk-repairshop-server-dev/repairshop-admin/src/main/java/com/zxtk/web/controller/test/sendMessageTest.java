package com.zxtk.web.controller.test;

import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONObject;
import com.zxtk.system.domain.dto.RootDTO;
import com.zxtk.system.domain.dto.Text;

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

/**
 * @projectName: zxtk-wms-server
 * @package: com.zxtk.web.controller.test
 * @className: sendMessageTest
 * @author: liuyong
 * @description: ${description}
 * @date: 2025/9/22 17:14
 * @version: 1.0
 */
public class sendMessageTest {
    public static void main(String[] args) {

        // 手机号从命令行传入，避免把真实号码写进仓库；用法：java com.zxtk.web.controller.test.sendMessageTest <手机号>
        if (args == null || args.length == 0) {
            System.out.println("用法: java com.zxtk.web.controller.test.sendMessageTest <手机号>");
            return;
        }
        sendWeChatMessage(args[0], "");
    }

    public static void sendWeChatMessage(String userIds, String context) {

        int agentId = 1000055;
        RootDTO rootDTO = new RootDTO();
        Text text = new Text();
        text.setContent(context);
        //rootDTO.setText(text);
        rootDTO.setTouser(userIds);
        rootDTO.setMsgtype("template_card");
        rootDTO.setAgentid(agentId);
        Map hashMap = new HashMap();
        hashMap.put("card_type", "text_notice");
    /*    Map hashMap1 = new HashMap();
        hashMap1.put("desc", "物品申领");
        hashMap.put("source", hashMap1);*/
        Map hashMap2 = new HashMap();
        hashMap2.put("title", "物品领用审批");
        hashMap2.put("desc", "liuyong 申请审批");
        hashMap.put("main_title", hashMap2);

        Map hashMap3 = new HashMap();
        hashMap3.put("type", 1);
        hashMap3.put("url", "https://wms.hbkjxy.cn?appType=wmsUser&pageType=approval&approvalId=153");
        hashMap3.put("title", "领取物品1");
        hashMap3.put("quote_text", "白酒 500ML 茅台");
        hashMap.put("quote_area", hashMap3);

        List list = new LinkedList();
        Map hashMap4 = new HashMap();
        hashMap4.put("title", "去审批");
        hashMap4.put("type", 1);
        hashMap4.put("url", "https://wms.hbkjxy.cn?appType=wmsUser&pageType=approval&approvalId=153");
        list.add(hashMap4);
        hashMap.put("jump_list", list);

        Map hashMap5 = new HashMap();
        hashMap5.put("type", 1);
        hashMap5.put("url", "https://wms.hbkjxy.cn?appType=wmsUser&pageType=approval&approvalId=153");
        hashMap.put("card_action", hashMap5);

        rootDTO.setTemplate_card(hashMap);
        String jsonInput = JSONObject.toJSONString(rootDTO);
        sendWeChat(jsonInput);


    }

    private static void sendWeChat(String jsonInput) {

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

    /**
     * 读取必需的运行环境配置：优先环境变量，其次 JVM 系统属性（-Dkey=value）。
     * 缺失时直接抛错，避免用空凭据调用接口后难以定位失败原因。
     */
    private static String requiredEnv(String key) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(key);
        }
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException("未配置 " + key + "，请在运行环境的环境变量（或 JVM 参数）中设置后再执行");
        }
        return value.trim();
    }

    private static String getAccessToken() {
        // 凭据从运行环境读取（环境变量优先，其次 JVM 参数），不要写进代码或提交到仓库
        String corpId = requiredEnv("WECHAT_CORP_ID");
        String secret = requiredEnv("WECHAT_CORP_SECRET");
        String accessToken;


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


        return accessToken;
    }


}
