package com.zxtk.common.utils.mapresult;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class GeocoderResultData {
    private GaoDeMapResult location; // 经纬度信息
    private String formatted_address; // 标准化地址
    private String level; // 解析精度（如：门牌号、街道、城市等）

    public String getLevel() {
        return level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    public String getFormatted_address() {
        return formatted_address;
    }

    public void setFormatted_address(String formatted_address) {
        this.formatted_address = formatted_address;
    }

    public GaoDeMapResult getLocation() {
        return location;
    }

    public void setLocation(GaoDeMapResult location) {
        this.location = location;
    }
}
