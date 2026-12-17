package com.zxtk.system.domain.vo;

import com.zxtk.common.annotation.Excel;
import lombok.Data;

@Data
public class ZxtkWmsProductTemple
{
    private static final long serialVersionUID = 1L;
    @Excel(name = "分类名称【请勿修改】",width=18)
    private String categoryName;
    @Excel(name = "商品编号【请勿修改】",width=18)
    private String productCode;
    @Excel(name = "商品名称【请勿修改】",width=18)
    private String productName;
    @Excel(name = "入库数量",width=18)
    private Long stock;
    @Excel(name = "规格【请勿修改】",width=18)
    private String specification;
    @Excel(name = "单位【请勿修改】",width=18)
    private String unit;

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getSpecification() {
        return specification;
    }

    public void setSpecification(String specification) {
        this.specification = specification;
    }

    public Long getStock() {
        return stock;
    }

    public void setStock(Long stock) {
        this.stock = stock;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductCode() {
        return productCode;
    }

    public void setProductCode(String productCode) {
        this.productCode = productCode;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }


}
