package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class HandleExceptionsQueryReq {
    @ApiModelProperty(name = "处理状态:0-未处理，1-已处理")
    private Long handleStatus;
    @ApiModelProperty(name = "处理日期:2025-10-16")
    private String handleTime;
    @ApiModelProperty(name = "关键字搜索")
    private String searchValue;
    @ApiModelProperty(name = "登陆用户Id")
    private String loginUserId;
    @ApiModelProperty(name = "记录id")
    private Long recordId;
    private java.util.List<Integer> statusList = java.util.Arrays.asList(0,  2, 3);


}
