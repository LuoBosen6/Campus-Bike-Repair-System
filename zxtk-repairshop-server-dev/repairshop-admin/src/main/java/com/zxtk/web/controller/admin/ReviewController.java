package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.ZxtkReview;
import com.zxtk.system.service.IZxtkReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/repairshop/review")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class ReviewController extends BaseController {
    @Autowired private IZxtkReviewService service;
    @GetMapping("/list") public TableDataInfo list(ZxtkReview query) { startPage(); return getDataTable(service.selectList(query)); }
    @GetMapping("/{id}") public AjaxResult detail(@PathVariable Long id) { return success(service.selectById(id)); }
    @DeleteMapping("/{id}") public AjaxResult delete(@PathVariable Long id) { return toAjax(service.delete(id)); }
}
