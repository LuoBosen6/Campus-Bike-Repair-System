package com.zxtk.common.utils;

import java.util.List;

public class GaodeGeoUtils {
    // 地球半径(米)
    private static final double EARTH_RADIUS = 6378137.0;

    /**
     * 计算两点之间的直线距离（米）
     * @param lng1 点1经度
     * @param lat1 点1纬度
     * @param lng2 点2经度
     * @param lat2 点2纬度
     * @return 距离（米）
     */
    public static double calculateDistance(double lng1, double lat1, double lng2, double lat2) {
        // 将角度转为弧度
        double radLat1 = Math.toRadians(lat1);
        double radLat2 = Math.toRadians(lat2);
        double radLng1 = Math.toRadians(lng1);
        double radLng2 = Math.toRadians(lng2);

        // Haversine公式
        double deltaLat = radLat2 - radLat1;
        double deltaLng = radLng2 - radLng1;
        double a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2)
                + Math.cos(radLat1) * Math.cos(radLat2)
                * Math.sin(deltaLng / 2) * Math.sin(deltaLng / 2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
           return EARTH_RADIUS * c;
    }

    /**
     * 判断点是否在指定距离区间内（两点之间的距离是否在 [min, max] 米范围内）
     *
     * @param lng1        点1经度
     * @param lat1        点1纬度
     * @param lng2        点2经度
     * @param lat2        点2纬度
     * @param minDistance 最小距离（米）
     * @param maxDistance 最大距离（米）
     * @return 是否在区间内
     */
    public static boolean isInDistanceRange(double lng1, double lat1, double lng2, double lat2,
                                            double minDistance, double maxDistance) {
        double distance = calculateDistance(lng1, lat1, lng2, lat2);
        return distance >= minDistance && distance <= maxDistance;
    }

    /**
     * 判断点是否在多边形区域内（射线法）
     *
     * @param pointLng      目标点经度
     * @param pointLat      目标点纬度
     * @param polygonPoints 多边形顶点坐标列表（经纬度对，格式：[[lng1,lat1], [lng2,lat2], ...]）
     * @return 是否在多边形内
     */
    public static boolean isPointInPolygon(double pointLng, double pointLat,
                                           List<double[]> polygonPoints) {
        int count = 0;
        int size = polygonPoints.size();
        for (int i = 0; i < size; i++) {
            double[] p1 = polygonPoints.get(i);
            double[] p2 = polygonPoints.get((i + 1) % size); // 最后一个点与第一个点连接

            double lng1 = p1[0], lat1 = p1[1];
            double lng2 = p2[0], lat2 = p2[1];

            // 点与多边形顶点重合
            if ((pointLng == lng1 && pointLat == lat1) || (pointLng == lng2 && pointLat == lat2)) {
                return true;
            }

            // 判断射线是否与边相交
            if ((lat1 > pointLat) != (lat2 > pointLat)) {
                // 计算交点经度
                double intersectLng = ((pointLat - lat1) * (lng2 - lng1)) / (lat2 - lat1) + lng1;
                // 若交点在目标点右侧，则计数+1
                if (pointLng < intersectLng) {
                    count++;
                }
            }
        }
        // 奇数次相交则在内部
        return count % 2 == 1;
    }
}
