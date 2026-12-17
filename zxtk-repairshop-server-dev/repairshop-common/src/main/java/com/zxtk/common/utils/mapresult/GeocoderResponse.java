package com.zxtk.common.utils.mapresult;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class GeocoderResponse {
    private int status; // 状态码（0=成功）
    private String message; // 错误信息（status≠0时返回）
    private GeocoderResultData result;

    public GeocoderResultData getResult() {
        return result;
    }

    public void setResult(GeocoderResultData result) {
        this.result = result;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }
}
