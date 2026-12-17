package com.zxtk.system.domain.dto;

import java.io.Serializable;

/**
 * @projectName: zxtk-vehicles-server
 * @package: com.zxtk.vehicles.model.dto
 * @className: re
 * @author: liuyong
 * @description: ${description}
 * @date: 2025/8/19 17:35
 * @version: 1.0
 */
public class Text implements Serializable {

    private String content;

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }
}
