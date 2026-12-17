package com.zxtk.system.domain.vo;

import lombok.Data;

@Data
public class CategoryReq {
    private Long categoryId;

    public Long getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }
}
