package com.zxtk.system.domain.dto;

import lombok.Data;

@Data
public class LoginDto {
    private String phone;
    private String code;
    private String role; // user&master
}
