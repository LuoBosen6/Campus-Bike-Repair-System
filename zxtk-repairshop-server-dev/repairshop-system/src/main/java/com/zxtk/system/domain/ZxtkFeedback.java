package com.zxtk.system.domain;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ZxtkFeedback {

    private Long id;
    private String title;
    private String type;
    private String content;
    private String img;
    private String phone;
    private String isDelete;
    private String status;
    private Long userId;
    private String userType;

    private String name;

    private LocalDateTime createTime;
    private LocalDateTime updateTime;


}
