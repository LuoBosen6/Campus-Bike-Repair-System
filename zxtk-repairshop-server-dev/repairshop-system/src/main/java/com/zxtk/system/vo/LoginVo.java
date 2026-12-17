package com.zxtk.system.vo;

import lombok.Data;

import java.util.Map;

@Data
public class LoginVo {
    private String role;
    private String token;
    private Map<String,Object> user;

}
