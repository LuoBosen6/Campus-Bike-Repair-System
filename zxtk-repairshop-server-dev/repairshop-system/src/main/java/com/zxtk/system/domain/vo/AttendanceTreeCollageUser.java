package com.zxtk.system.domain.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
public class AttendanceTreeCollageUser {
    @Schema(name = "用户Id",description = "用户Id")
    private String userId;
    @Schema(name = "用户名称",description = "用户名称")
    private String userName;
}
