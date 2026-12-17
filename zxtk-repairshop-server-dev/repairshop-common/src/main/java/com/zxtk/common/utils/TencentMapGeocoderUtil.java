package com.zxtk.common.utils;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonMappingException;
import com.zxtk.common.utils.mapresult.GaoDeMapResult;
import com.zxtk.common.utils.mapresult.GeocoderResponse;
import cn.hutool.http.HttpRequest;
import cn.hutool.http.HttpResponse;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.HashMap;
import java.util.Map;
public class TencentMapGeocoderUtil {
    // 腾讯地图API配置（替换为你的Key）
    private static final String API_KEY = "4SUBZ-TCFKT-6EYX6-LU7HE-HEZFF-U6FBV";
    private static final String GEOCODER_URL = "https://apis.map.qq.com/ws/geocoder/v1/";
    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    /**
     * 根据地址获取经纬度
     * @param address 详细地址（如：北京市海淀区中关村大街1号）
     * @return 经纬度结果（包含lng经度、lat纬度）
     * @throws Exception 网络异常、API返回错误等
     */
    public static GaoDeMapResult getLngLatByAddress(String address)  {
        // 1. 构建请求参数
        Map<String, Object> params = new HashMap<>();
        params.put("address", address);
        params.put("key", API_KEY);
        params.put("output", "json"); // 指定返回JSON格式
        try {
            Thread.sleep(1200);
        }catch (Exception  e){
            e.printStackTrace();
        }
        // 2. 发送HTTP GET请求（Hutool简化请求）
        try (HttpResponse response = HttpRequest.get(GEOCODER_URL)
                .form(params) // 拼接GET参数
                .timeout(5000) // 超时时间5秒
                .execute()) {
            // 3. 验证响应状态
            if (!response.isOk()) {
                throw new RuntimeException("腾讯地图API请求失败，状态码：" + response.getStatus());
            }

            // 4. 解析JSON响应（转实体类）
            String responseBody = response.body();
            GeocoderResponse geocoderResponse = OBJECT_MAPPER.readValue(responseBody, GeocoderResponse.class);
            // 5. 验证API返回状态（腾讯地图API错误码：0为成功）
            if (geocoderResponse.getStatus() != 0) {
                throw new RuntimeException(
                        String.format("地址解析失败：错误码=%d，错误信息=%s",
                                geocoderResponse.getStatus(), geocoderResponse.getMessage())
                );
            }
            // 6. 提取经纬度并返回
            return geocoderResponse.getResult().getLocation();
        } catch (JsonMappingException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        } catch (JsonProcessingException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
    }

    // ==================== 实体类（映射API返回JSON）====================

    /**
     * 经纬度结果实体
     */
    public static void main(String[] args) {
        try {
            //118.618051
            //39.218099
            String address = "北京市朝阳区";
            GaoDeMapResult result = getLngLatByAddress(address);
            System.out.printf("地址：%s%n经度：%.6f%n纬度：%.6f%n",address, result.getLng(), result.getLat());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
