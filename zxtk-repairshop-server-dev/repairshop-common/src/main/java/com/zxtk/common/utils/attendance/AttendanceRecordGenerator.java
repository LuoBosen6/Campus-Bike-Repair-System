package com.zxtk.common.utils.attendance;

import cn.hutool.core.date.DateUtil;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class AttendanceRecordGenerator {
    // 考勤组规则相关参数
    private String attendanceGroupName;
    // 考勤日期，如 ["一", "二", "三", "四", "五"]
    private List<String> attendanceWeekdays;
    // 考勤时间范围，如 "18:00-20:00"
    private String attendanceTimeRange;

    // 构造方法，接收考勤组规则
    public AttendanceRecordGenerator(String attendanceGroupName, List<String> attendanceWeekdays, String attendanceTimeRange) {
        this.attendanceGroupName = attendanceGroupName;
        this.attendanceWeekdays = attendanceWeekdays;
        this.attendanceTimeRange = attendanceTimeRange;
    }

    // 预生成指定日期范围内的签到记录
    public List<AttendanceRecord> generateRecords(Date startDate, Date endDate) {
        List<AttendanceRecord> records = new ArrayList<>();
        // 分割考勤时间范围为开始时间和结束时间
        String[] timeParts = attendanceTimeRange.split("-");
        if (timeParts.length != 2) {
            throw new IllegalArgumentException("考勤时间格式错误，应为'HH:mm-HH:mm'");
        }
        String startTimeStr = timeParts[0];
        String endTimeStr = timeParts[1];

        Date currentDate = startDate;
        while (!currentDate.after(endDate)) {
            // 获取当前日期对应的星期（中文，如"一"）
            String weekDay = DateUtil.dayOfWeekEnum(currentDate).toChinese("星期");
            // 从"星期一"中提取"一"
            weekDay = weekDay.substring(2);
            // 如果当前日期是考勤日期，则生成签到记录
            if (attendanceWeekdays.contains(weekDay)) {
                // 拼接日期和开始时间得到签到开始时间
                Date signInStartTime = DateUtil.parse(DateUtil.format(currentDate, "yyyy-MM-dd") + " " + startTimeStr);
                // 拼接日期和结束时间得到签到结束时间
                Date signInEndTime = DateUtil.parse(DateUtil.format(currentDate, "yyyy-MM-dd") + " " + endTimeStr);
                AttendanceRecord record = new AttendanceRecord();
                record.setAttendanceGroupName(attendanceGroupName);
                record.setSignInDate(currentDate);
                record.setSignInStartTime(signInStartTime);
                record.setSignInEndTime(signInEndTime);
                records.add(record);
            }
            // 日期加1天
            currentDate = DateUtil.offsetDay(currentDate, 1);
        }
        return records;
    }

    // 复用距离计算方法（同场景1的Haversine实现）
    private static double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        double EARTH_RADIUS = 6371000;
        double radLat1 = Math.toRadians(lat1);
        double radLon1 = Math.toRadians(lon1);
        double radLat2 = Math.toRadians(lat2);
        double radLon2 = Math.toRadians(lon2);

        double deltaLat = radLat2 - radLat1;
        double deltaLon = radLon2 - radLon1;

        double a = Math.sin(deltaLat / 2) * Math.sin(deltaLat / 2)
                + Math.cos(radLat1) * Math.cos(radLat2)
                * Math.sin(deltaLon / 2) * Math.sin(deltaLon / 2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return EARTH_RADIUS * c;
    }

    // 判断目标点是否在中心点的圆形栅栏内
    public static boolean isInCircleFence(
            double centerLat, double centerLon,  // 栅栏中心点
            double targetLat, double targetLon, // 目标点
            double radius                       // 栅栏半径（米）
    ) {
        double distance = calculateDistance(centerLat, centerLon, targetLat, targetLon);
        return distance <= radius; // 距离≤半径 → 在栅栏内
    }


//    public static void main(String[] args) {
//        // 栅栏中心点C（便利店）
//        double centerLat = 30.2500;
//        double centerLon = 120.1200;
//        // 目标点D（用户位置）
//        double targetLat = 30.2530;
//        double targetLon = 120.1220;
//        // 栅栏半径：500米
//        double radius = 500;
//
//        // 判断结果
//        boolean isInFence = isInCircleFence(centerLat, centerLon, targetLat, targetLon, radius);
//        System.out.println(isInFence ? "用户在便利店500米范围内" : "用户不在便利店500米范围内");
//        // 计算距离约为480米 → 输出“在范围内”
//    }


    // 测试方法
    public static void main(String[] args) {
        // 示例考勤组规则
        String groupName = "测试考勤组";
        List<String> weekdays = new ArrayList<>();
        weekdays.add("一");
        weekdays.add("二");
        weekdays.add("三");
        weekdays.add("四");
        weekdays.add("五");
        weekdays.add("六");
//        weekdays.add("日");
        String timeRange = "18:00-19:00";
        AttendanceRecordGenerator generator = new AttendanceRecordGenerator(groupName, weekdays, timeRange);
        // 生成2025-10-13到2025-10-17的签到记录
        Date startDate = DateUtil.parse("2025-10-21");
        Date endDate = DateUtil.parse("2025-10-31");
        List<AttendanceRecord> records = generator.generateRecords(startDate, endDate);
        for (AttendanceRecord record : records) {
            System.out.println(record);
        }
    }
}
