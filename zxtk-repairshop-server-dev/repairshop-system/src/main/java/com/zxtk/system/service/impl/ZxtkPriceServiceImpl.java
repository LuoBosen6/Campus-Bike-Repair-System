package com.zxtk.system.service.impl;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.common.utils.StringUtils;
import com.zxtk.system.domain.ZxtkPrice;
import com.zxtk.system.mapper.ZxtkPriceMapper;
import com.zxtk.system.service.IZxtkPriceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

/**
 * 服务项目 / 配件 / 救援费规则的业务实现。
 *
 * <p>本层负责三类处理：
 * <ol>
 *   <li>存在性：查询单条时不存在直接抛业务异常；更新前先确认记录可用（已逻辑删除的视为不存在）</li>
 *   <li>取值校验：type 只允许 0/1/2，名称必填，价格与库存不能为负</li>
 *   <li>默认值：新增时状态为空则默认上架（"0"）</li>
 * </ol>
 *
 * <p>已知边界（如后续要收紧，改这里即可）：金额只校验非负，未做上限与小数位校验
 * （位数目前依赖前端 :precision="2" 约束）；库存是绝对值覆盖语义，
 * 补货由前端算好"当前库存 + 补货数量"后整体提交；成本价与预警阈值的非负校验暂缺。
 */
@Service
public class ZxtkPriceServiceImpl implements IZxtkPriceService {
    @Autowired private ZxtkPriceMapper mapper;

    /** 查询单条：不存在或已逻辑删除时抛 ServiceException，由全局异常处理器转成业务错误提示 */
    public ZxtkPrice selectById(Long id) {
        ZxtkPrice value = mapper.selectById(id);
        if (value == null) throw new ServiceException("项目不存在");
        return value;
    }

    /** 条件查询列表：不做额外校验，type 为空即查全部类型 */
    public List<ZxtkPrice> selectList(ZxtkPrice query) { return mapper.selectList(query); }

    /** 新增：先校验类型/名称/价格/库存，状态缺省为 "0"（上架中/生效中），再落库并回填主键 */
    public int insert(ZxtkPrice price) {
        validate(price);
        if (price.getStatus() == null) price.setStatus("0");
        return mapper.insert(price);
    }

    /** 更新：priceId 必填，且记录必须存在；价格、库存若传值则不能为负；未传字段保持原值 */
    public int update(ZxtkPrice price) {
        if (price.getPriceId() == null) throw new ServiceException("缺少项目ID");
        selectById(price.getPriceId());
        if (price.getPrice() != null && price.getPrice().compareTo(BigDecimal.ZERO) < 0) {
            throw new ServiceException("价格不能小于0");
        }
        if (price.getStock() != null && price.getStock() < 0) throw new ServiceException("库存不能小于0");
        return mapper.update(price);
    }

    /** 批量删除：逻辑删除（is_delete 置 1），记录仍保留在表中 */
    public int deleteByIds(Long[] ids) { return mapper.deleteByIds(ids); }

    /** 新增校验：类型必须是 0/1/2，名称必填，价格必填且不能为负，库存传值时不能为负 */
    private static void validate(ZxtkPrice price) {
        if (price == null || !isOneOf(price.getType(), "0", "1", "2")) throw new ServiceException("项目类型不正确");
        if (StringUtils.isEmpty(price.getPartName())) throw new ServiceException("名称不能为空");
        if (price.getPrice() == null || price.getPrice().compareTo(BigDecimal.ZERO) < 0) throw new ServiceException("价格不正确");
        if (price.getStock() != null && price.getStock() < 0) throw new ServiceException("库存不能小于0");
    }

    /** 判断 value 是否命中给定集合之一（本地小工具，避免为此引入额外依赖） */
    private static boolean isOneOf(String value, String... values) {
        for (String item : values) if (item.equals(value)) return true;
        return false;
    }
}
