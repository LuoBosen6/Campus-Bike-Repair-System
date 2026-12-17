package com.zxtk.common.api;

import lombok.Data;
import lombok.experimental.Accessors;

@Data
@Accessors(chain = true)
public class ApiUrl {
    private String corpId;
    private String secret;
    private Integer agentId;
}
