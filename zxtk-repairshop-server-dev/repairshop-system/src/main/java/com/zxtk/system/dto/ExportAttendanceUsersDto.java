package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.util.List;

@Data
public class ExportAttendanceUsersDto {
    @ApiModelProperty("登陆用户Id")
    private String loginUserId;
    @ApiModelProperty("登陆用户名称")
    private String loginUserUserName;
    @ApiModelProperty("查询开始时间")
    private String startDate;
    @ApiModelProperty("查询结束时间")
    private String endDate;
    @ApiModelProperty("状态打卡状态：0-未打卡，1-已打卡，2-迟到，3-打卡位置偏移")
    private Long checkInStatus;
    @ApiModelProperty("查询用户集合")
    private List<String> userIds;
}
