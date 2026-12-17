package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkPrice;
import java.util.List;

/**
 * 服务项目 / 配件 / 救援费规则的数据访问接口，SQL 见 mapper/system/ZxtkPriceMapper.xml。
 *
 * <p>本表为软删除：所有查询自动过滤 is_delete=1 的记录，删除接口只做逻辑删除。
 * 需要按 type（0 服务、1 配件、2 救援费规则）区分数据，条件查询的筛选字段都是可选的。
 */
public interface ZxtkPriceMapper {
    /** 按主键查询单条（仅未删除记录），不存在返回 null */
    ZxtkPrice selectById(Long priceId);

    /** 条件查询列表：type、partName（模糊）、partCategory、status 均为可选条件，按创建时间倒序 */
    List<ZxtkPrice> selectList(ZxtkPrice query);

    /** 新增：回填自增主键 priceId；库存为空按 0 处理，创建/更新时间由 SQL 取数据库当前时间 */
    int insert(ZxtkPrice price);

    /** 按主键动态更新：只更新非 null 的字段，未传的字段保持库里原值，并刷新 update_time */
    int update(ZxtkPrice price);

    /** 按主键批量逻辑删除（is_delete 置 1），记录仍保留在表中 */
    int deleteByIds(Long[] ids);
}
