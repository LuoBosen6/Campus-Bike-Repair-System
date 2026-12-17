package com.zxtk.system.domain.vo;

import com.zxtk.common.annotation.Excel;

import java.io.Serializable;

/**
 * @projectName: zxtk-wms-server
 * @package: com.zxtk.system.domain.vo
 * @className: EarlyWarn
 * @author: liuyong
 * @description: ${description}
 * @date: 2025/9/22 16:07
 * @version: 1.0
 */
public class EarlyWarnVo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 商品分类id
     */
    private Long categoryId;

    /**
     * 分类名称
     */
    @Excel(name = "分类名称")
    private String categoryName;

    /**
     * 分类类型
     */
    @Excel(name = "分类类型")
    private String categoryType;

    /**
     * 预警数量
     */
    @Excel(name = "预警数量")
    private Integer WarnNum;

    public Long getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getCategoryType() {
        return categoryType;
    }

    public void setCategoryType(String categoryType) {
        this.categoryType = categoryType;
    }

    public Integer getWarnNum() {
        return WarnNum;
    }

    public void setWarnNum(Integer warnNum) {
        WarnNum = warnNum;
    }
}
