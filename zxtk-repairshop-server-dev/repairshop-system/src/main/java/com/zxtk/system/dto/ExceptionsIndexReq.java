package com.zxtk.system.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
public class ExceptionsIndexReq {
    @Schema(description = "登陆用户Id")
    private String loginUserId;
    @Schema(description = "登陆用户名称")
    private String userName;
}
