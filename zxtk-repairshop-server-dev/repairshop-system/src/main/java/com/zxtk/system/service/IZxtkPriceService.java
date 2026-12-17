package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkPrice;
import java.util.List;

/**
 * 服务项目 / 配件 / 救援费规则的业务接口。
 *
 * <p>读写都基于软删除语义：被删除的记录不再出现在查询结果中，也不能再被更新。
 * 三类数据用 type 区分：0 服务定价、1 配件、2 救援费规则。
 */
public interface IZxtkPriceService {
    /** 按主键查询，记录不存在（或已删除）时抛 ServiceException("项目不存在") */
    ZxtkPrice selectById(Long id);

    /** 条件查询列表（type、名称模糊、分类、状态），不做额外校验 */
    List<ZxtkPrice> selectList(ZxtkPrice query);

    /** 新增：校验类型、名称、价格、库存后落库；状态为空时默认上架（"0"） */
    int insert(ZxtkPrice price);

    /** 更新：要求 priceId 非空且记录可用，价格与库存传值时不能为负；未传字段保持原值 */
    int update(ZxtkPrice price);

    /** 批量删除（逻辑删除，is_delete 置 1） */
    int deleteByIds(Long[] ids);
}
