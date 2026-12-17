package com.zxtk.system.domain.vo;

import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 商品信息对象 zxtk_wms_product
 * 
 * @author zxtk
 * @date 2025-09-18
 */
public class ZxtkWmsProductInport extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    @Excel(name = "商品ID")
    private Long productId;

    /** 商品编码 */
    @Excel(name = "入库数量")
    private Long quantity;
}
