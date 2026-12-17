package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.service.IZxtkWorkOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/repairshop/order")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class OrderController extends BaseController {
    @Autowired private IZxtkWorkOrderService service;
    @GetMapping("/list") public TableDataInfo list(ZxtkWorkOrder query) { startPage(); return getDataTable(service.selectList(query)); }
    @GetMapping("/{id}") public AjaxResult detail(@PathVariable Long id) { return success(service.selectById(id)); }
    @PostMapping public AjaxResult add() { return error("管理端不能代替用户创建工单"); }
    @PutMapping public AjaxResult edit(@RequestBody ZxtkWorkOrder order) { return toAjax(service.update(order)); }
    @DeleteMapping("/{ids}") public AjaxResult delete(@PathVariable Long[] ids) {
        int rows = 0; for (Long id : ids) rows += service.delete(id); return toAjax(rows);
    }
    @GetMapping("/statistics") public AjaxResult statistics() { return success(service.dashboard().get("stats")); }
}
