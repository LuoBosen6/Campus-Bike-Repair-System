package com.zxtk.common.utils;

import com.alibaba.fastjson2.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import com.zxtk.common.utils.mapresult.GaoDeMapResult;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

public class GaoDeMapGeocoderUtil {
    //private static final String GAODE_API_KEY = "0ffb16debfd0a521a27559949525cc52";
    private static final String GAODE_API_KEY = "5f76c28d66bdcd30bcfdd9b87ddce129";

    // 替换为你的高德 Web 服务 API Key（必须申请 V5 兼容的 Key）
    // V5 版本地点关键字搜索接口
    private static final String PLACE_SEARCH_URL = "https://restapi.amap.com/v5/place/text";


    // 高德逆地理编码API地址
    private static final String REVERSE_GEOCODING_URL = "https://restapi.amap.com/v3/geocode/regeo";


    private static final OkHttpClient client = new OkHttpClient();


    public static GaoDeMapResult getLngLatByAddress(String address) {
        GaoDeMapResult gaoDeMapResult = new GaoDeMapResult();
        // 1. 构建请求参数
        // 搜索参数：关键字 + 区域（提高精度，避免全国搜索）
        String keywords = "河北科技学院"; // 搜索关键字（必填）
        String region = "";    // 搜索区域（可选，建议填写）
        boolean cityLimit = true;    // 严格限制在 region 区域内（可选）
        String showFields = "name,location,address,cityname,adname"; // 需要返回的字段
        try {
            // 调用接口搜索地点并获取经纬度
            JSONArray poiResults = searchPlace(keywords, region, cityLimit, showFields);
            if (poiResults != null && !poiResults.isEmpty()) {
                // 解析第一个结果（默认按匹配度排序）
                JSONObject firstPoi = poiResults.getJSONObject(0);
                System.out.println("=== 搜索结果 ===");
                System.out.println("地点名称：" + firstPoi.getString("name"));
                System.out.println("经纬度：" + firstPoi.getString("location"));
                System.out.println("详细地址：" + firstPoi.getString("address"));
                System.out.println("所属城市：" + firstPoi.getString("cityname"));
                System.out.println("所属区县：" + firstPoi.getString("adname"));

                // 分割经纬度（经度,纬度）
                String location = firstPoi.getString("location");
                if (location != null && !location.isEmpty()) {
                    String[] lonLat = location.split(",");
                    if (lonLat.length >= 2) {
                        System.out.println("经度：" + lonLat[0]);
                        System.out.println("纬度：" + lonLat[1]);
                        // 确保 gaoDeMapResult 不为 null
                        if (gaoDeMapResult != null) {
                            gaoDeMapResult.setLng(Double.parseDouble(lonLat[0]));
                            gaoDeMapResult.setLat(Double.parseDouble(lonLat[1]));
                        }
                    }
                }

            } else {
                System.out.println("未搜索到匹配的地点");
            }
        } catch (IOException e) {
            System.err.println("请求异常：" + e.getMessage());
        }
        return gaoDeMapResult;
    }

    /**
     * 调用高德 V5 地点搜索 API
     *
     * @param keywords   搜索关键字（必填，长度≤80字符）
     * @param region     搜索区域（可选，城市名/城市编码/区域编码）
     * @param cityLimit  是否严格限制区域（true=仅区域内结果）
     * @param showFields 需要返回的字段（多个用逗号分隔）
     * @return POI 结果数组，无结果返回 null
     */
    public static JSONArray searchPlace(String keywords, String region, boolean cityLimit, String showFields) throws IOException {
        // 1. 编码关键字（处理中文和特殊字符）
        String encodedKeywords = URLEncoder.encode(keywords, String.valueOf(StandardCharsets.UTF_8));

        // 2. 构建请求 URL（拼接所有参数）
        StringBuilder urlBuilder = new StringBuilder(PLACE_SEARCH_URL);
        urlBuilder.append("?key=").append(GAODE_API_KEY)
                .append("&keywords=").append(encodedKeywords)
                .append("&city_limit=").append(cityLimit ? "true" : "false");

        // 可选参数：添加区域（若不为空）
        if (region != null && !region.trim().isEmpty()) {
            urlBuilder.append("&region=").append(URLEncoder.encode(region, String.valueOf(StandardCharsets.UTF_8)));
        }

        // 可选参数：指定返回字段（若不为空）
        if (showFields != null && !showFields.trim().isEmpty()) {
            urlBuilder.append("&show_fields=").append(showFields);
        }

        // 3. 发送 HTTP GET 请求
        OkHttpClient client = new OkHttpClient();
        Request request = new Request.Builder()
                .url(urlBuilder.toString())
                .get()
                .addHeader("Content-Type", "application/json;charset=UTF-8")
                .build();

        // 4. 处理响应
        try (Response response = client.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                throw new IOException("HTTP请求失败，状态码：" + response.code());
            }

            // 5. 解析 JSON 响应
            String responseBody = response.body().string();
            JSONObject jsonObject = JSONObject.parseObject(responseBody);

            // 6. 校验 API 状态（1=成功，0=失败）
            String status = jsonObject.getString("status");
            if (!"1".equals(status)) {
                String info = jsonObject.getString("info");
                String infocode = jsonObject.getString("infocode");
                System.err.println("API调用失败：" + info + "（错误码：" + infocode + "）");
                return null;
            }
            // 7. 返回 POI 结果数组
            return jsonObject.getJSONArray("pois");
        }
    }


    /**
     * 根据经纬度获取详细位置信息
     *
     * @param longitude 经度（例如：116.481028）
     * @param latitude  纬度（例如：39.921983）
     * @return 位置信息JSON字符串（包含省、市、区、街道等）
     * @throws IOException 网络请求异常
     */
    public  static  String  getAddressByLngLat(double longitude, double latitude) throws IOException {
        // 构建请求参数
        String url = String.format("%s?location=%s,%s&key=%s&extensions=all",
                REVERSE_GEOCODING_URL,
                longitude,  // 经度在前
                latitude,   // 纬度在后
                GAODE_API_KEY);

        // 发送GET请求
        Request request = new Request.Builder().url(url).build();
        try (Response response = client.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                throw new IOException("请求失败: " + response);
            }
            return response.body().string();
        }
    }

    /**
     * 解析位置信息（提取关键字段）
     *
     * @param jsonResponse 接口返回的JSON字符串
     * @return 格式化的位置信息（例如：北京市朝阳区XX街道）
     */
    public static  String parseAddress(String jsonResponse) {
        JSONObject json = JSONObject.parseObject(jsonResponse);
        System.out.println("Response: " + jsonResponse);
        JSONObject regeoObject = json.getJSONObject("regeocode");
//        System.out.println("Response: " + jsonResponse);
//        String status = json.getString("status");
//        if (!"1".equals(status)) { // status=1表示成功
//            return "获取位置失败：" + json.getString("info");
//        }
//        // 提取详细地址信息
//        JSONObject regeoObject = json.getJSONObject("regeocode");
//        if (regeoObject == null) {
//            return "未找到对应位置";
//        }
//
//        String formattedAddress = regeoObject.getString("formatted_address");
//        JSONObject addressComponent = regeoObject.getJSONObject("addressComponent");
//
//        // 提取省、市、区、街道（按需获取）
//        String province = addressComponent.getString("province");
//        String city = addressComponent.getString("city");
//        String district = addressComponent.getString("district");
//        String street = addressComponent.getString("street");
//
//        return String.format("完整地址：%s\n省：%s\n市：%s\n区：%s\n街道：%s",
//                formattedAddress, province, city, district, street);
        return regeoObject.toString();
    }


    //    public static void main(String[] args) {
//        // 搜索参数：关键字 + 区域（提高精度，避免全国搜索）
//        String address = "河北科技学院"; // 搜索关键字（必填）
//        GaoDeMapResult result =    getLngLatByAddress(address);
//        System.out.printf("地址：%s%n经度：%.6f%n纬度：%.6f%n",
//                address, result.getLng(), result.getLat());
//    }
// 测试示例
    public static void main(String[] args) {
        GaoDeMapGeocoderUtil geoCoder = new GaoDeMapGeocoderUtil();
        try {
            // 示例：北京天安门附近经纬度
            double lng = 116.403874;
            double lat = 39.914885;

            String json = geoCoder.getAddressByLngLat(lng, lat);
            String address = geoCoder.parseAddress(json);
            System.out.println(address);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

}
