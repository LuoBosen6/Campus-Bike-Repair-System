package com.zxtk.system.domain;

import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;

/**
 * 服务项目、配件与计费规则实体（对应表 zxtk_price）。
 *
 * <p>三类数据共用一张表，由 {@link #type} 区分：
 * <ul>
 *   <li>{@code 0} 服务定价：维修一口价（工时费），使用 partName / partCategory / price / status</li>
 *   <li>{@code 1} 配件：在服务的基础上额外使用 stock（库存）、costPrice（进价）、warningThreshold（库存预警阈值）</li>
 *   <li>{@code 2} 救援费规则：使用 price 加 unit（计费单位，如"次""公里"）与 remark（规则说明）</li>
 * </ul>
 *
 * <p>该表为软删除表：{@code isDelete} 为 0 表示有效、1 表示已删除，
 * Mapper 中的查询条件统一带 {@code is_delete=0}，删除接口只把该标记置 1。
 *
 * <p>remark、createTime、updateTime 等公共字段继承自 {@link BaseEntity}，本类不再重复声明。
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ZxtkPrice extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /** 主键（自增） */
    private Long priceId;

    /** 项目类型：0 服务、1 配件、2 救援费规则（新增/更新时由服务层校验取值） */
    private String type;

    /** 名称：服务项目名 / 配件名称 / 计费规则名称 */
    private String partName;

    /** 分类：服务为故障分类（如 轮胎类、刹车类），配件为配件分类（如 电池类） */
    private String partCategory;

    /** 售价：服务=维修一口价（工时费），配件=统一售价，规则=费用金额 */
    private BigDecimal price;

    /** 计费单位：仅救援费规则使用（如 次、公里） */
    private String unit;

    /** 库存数量：仅配件使用 */
    private Integer stock;

    /** 进价（成本价）：仅配件使用，只在管理端维护 */
    private BigDecimal costPrice;

    /** 库存预警阈值：库存小于该值时前端标红提示，仅配件使用 */
    private Integer warningThreshold;

    /** 状态：0 上架中/生效中、1 已下架/未启用 */
    private String status;

    /** 软删除标记：0 未删除、1 已删除 */
    private Integer isDelete;
}
