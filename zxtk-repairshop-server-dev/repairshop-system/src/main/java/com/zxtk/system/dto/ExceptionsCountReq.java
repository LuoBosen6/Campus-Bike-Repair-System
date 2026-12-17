package com.zxtk.system.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
public class ExceptionsCountReq {
    @Schema(description = "登陆用户Id")
    private String loginUserId;

}
