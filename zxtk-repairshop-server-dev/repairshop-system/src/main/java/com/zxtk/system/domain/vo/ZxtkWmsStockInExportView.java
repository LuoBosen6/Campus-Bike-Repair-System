package com.zxtk.system.domain.vo;

import com.zxtk.common.annotation.Excel;
import lombok.Data;

/**
 * 入库单对象 zxtk_wms_stock_in
 *
 * @author zxtk
 * @date 2025-09-18
 */
@Data
public class ZxtkWmsStockInExportView{
    private static final long serialVersionUID = 1L;
    /**
     * 入库单号
     */
    @Excel(name = "入库单号")
    private String stockInNo;


    @Excel(name = "商品分类")

    private String categoryName;

    @Excel(name = "商品编号")
    private String productCode;
    /**
     * 入库仓库ID
     */
    @Excel(name = "商品名称")
    private String productName;

    /**
     * 供应商ID
     */
    @Excel(name = "个数")
    private Long quantity;

    /**
     * 操作人ID
     */
    @Excel(name = "单位")
    private String unit;

}
