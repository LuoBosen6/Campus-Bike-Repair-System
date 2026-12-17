package com.zxtk.system.service.impl;

import com.alibaba.fastjson2.JSONObject;
import com.zxtk.system.service.WeMinProgService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

/**
 * @projectName: campus-bike-repair
 * @package: com.zxtk.system.service.impl
 * @className: WeMinProgServiceImpl
 * @author: liuyong
 * @description:
 * @date: 2026/1/22 13:53
 * @version: 1.0
 */
@Service
public class WeMinProgServiceImpl implements WeMinProgService {


    // 微信接口凭证获取地址
    private static final String ACCESS_TOKEN_URL = "https://api.weixin.qq.com/cgi-bin/stable_token";
    // 获取小程序码接口地址
    private static final String GET_WXACODE_URL = "https://api.weixin.qq.com/wxa/getwxacodeunlimit";

    // 应用ID和密钥（请替换为实际值）
    @Value("${zxtkmin.appId}")
    private String APP_ID;

    @Value("${zxtkmin.secret}")
    private String SECRET;


    @Override
    public String getAccessToken(String jsonInput) {
        Map param = new HashMap<>();
        param.put("grant_type", "client_credential");
        param.put("appid", APP_ID);
        param.put("secret", SECRET);

        jsonInput = JSONObject.toJSONString(param);

        StringBuilder response = null;
        //String accessToken = getAccessToken();
        String urlWeChat = ACCESS_TOKEN_URL;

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
        JSONObject jsonObject = JSONObject.parseObject(data);
        String access_token = jsonObject.getString("access_token");
        System.out.println("Response: " + data);

        return access_token;

    }

    @Override
    public String generateQRCode(String accessToken, String page, String type, String userId) {
        try {

            String url = GET_WXACODE_URL + "?access_token=" + accessToken;
            URL apiUrl = new URL(url);
            HttpURLConnection connection = (HttpURLConnection) apiUrl.openConnection();
            connection.setRequestMethod("POST");
            connection.setDoOutput(true);
            // 设置请求参数
            Map param = new HashMap<>();
            param.put("scene", "userId=" + userId);
            param.put("page", page);
            param.put("env_version", type);
            param.put("check_path", false);


            String string = JSONObject.toJSONString(param);
            connection.getOutputStream().write(string.getBytes("UTF-8"));
            connection.getOutputStream().flush();
            connection.getOutputStream().close();
            // 以InputStream形式获取响应
            InputStream responseInputStream = connection.getInputStream();

            // 从InputStream中读取图像字节
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = responseInputStream.read(buffer)) != -1) {
                outputStream.write(buffer, 0, bytesRead);
            }
            byte[] bytes = outputStream.toByteArray();
            String base64String = Base64.getEncoder().encodeToString(bytes);
            // 关闭连接和流
            responseInputStream.close();
            connection.disconnect();
            System.out.println(base64String);
            return base64String;
            //return bytes;
        } catch (Exception e) {
            System.out.println("生成二维码失败");
        }
        return null;
    }

}
