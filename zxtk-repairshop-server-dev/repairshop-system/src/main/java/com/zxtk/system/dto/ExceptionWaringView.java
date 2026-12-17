package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 打卡异常数据
 */
@Data
public class ExceptionWaringView {
    @ApiModelProperty("姓名")
    private Integer recordCount;
    @ApiModelProperty("专业Id")
    private String userId;
    @ApiModelProperty("查询时间")
    private String userName;
    @ApiModelProperty("规则Id")
    private String collegeId;
    @ApiModelProperty("异常类型0-未打卡，1-已打卡，2-延迟，3-打卡位置偏移")
    private String collegeName;
    @ApiModelProperty("记录Id")
    private String recordIds;
    @ApiModelProperty("打卡状态")
    private Integer checkInStatus;
    @ApiModelProperty("登陆用户Id")
    private String filterUserId;

}
