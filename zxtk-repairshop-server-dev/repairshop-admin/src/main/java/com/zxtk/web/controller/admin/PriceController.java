package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.ZxtkPrice;
import com.zxtk.system.service.IZxtkPriceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 服务项目 / 配件 / 救援费规则管理接口（路径 /repairshop/price）。
 *
 * <p>管理端专用，类级要求 admin 角色。前端的"服务定价""配件库管理""救援费配置"三个 Tab
 * 复用同一套 CRUD 接口，靠请求参数或请求体里的 {@code type} 区分
 * （0 服务、1 配件、2 救援费规则）；上架下架、配件补货也走更新接口，只提交 priceId 加需要变更的字段。
 *
 * <p>入参直接使用实体 {@link ZxtkPrice} 接收，字段合法性校验在 Service 层完成。
 */
@RestController
@RequestMapping("/repairshop/price")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class PriceController extends BaseController {
    @Autowired private IZxtkPriceService service;

    /** 分页列表：type、partName（模糊）、partCategory、status 为可选筛选条件 */
    @GetMapping("/list")
    public TableDataInfo list(ZxtkPrice query) {
        startPage();
        return getDataTable(service.selectList(query));
    }

    /** 明细：按主键查询，记录不存在时由 Service 抛业务异常 */
    @GetMapping("/{id}")
    public AjaxResult detail(@PathVariable Long id) {
        return success(service.selectById(id));
    }

    /** 新增：type、partName、price 必填，其余字段可选 */
    @PostMapping
    public AjaxResult add(@RequestBody ZxtkPrice price) {
        return toAjax(service.insert(price));
    }

    /** 修改：请求体需带 priceId，只提交需要变更的字段，未提交的字段保持原值 */
    @PutMapping
    public AjaxResult edit(@RequestBody ZxtkPrice price) {
        return toAjax(service.update(price));
    }

    /** 批量删除（逻辑删除）：ids 支持逗号分隔的多个主键，也支持数组形式 */
    @DeleteMapping("/{ids}")
    public AjaxResult delete(@PathVariable Long[] ids) {
        return toAjax(service.deleteByIds(ids));
    }
}
