package com.zxtk.system.dto;

import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class QueryUserReq {
    @ApiModelProperty("用户名")
    private String userName;
    @ApiModelProperty("院系Id")
    private String collageId;
}
