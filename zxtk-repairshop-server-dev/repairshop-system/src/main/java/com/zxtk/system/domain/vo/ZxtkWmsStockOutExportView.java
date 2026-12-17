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
public class ZxtkWmsStockOutExportView {
    private static final long serialVersionUID = 1L;
    /**
     * 入库单号
     */
    @Excel(name = "出库单号")
    private String stockOutNo;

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
