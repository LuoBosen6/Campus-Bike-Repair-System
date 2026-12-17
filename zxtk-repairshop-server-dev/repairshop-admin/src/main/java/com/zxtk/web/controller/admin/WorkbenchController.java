package com.zxtk.web.controller.admin;

import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.system.service.IZxtkWorkOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/repairshop/workbench")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class WorkbenchController {
    @Autowired private IZxtkWorkOrderService service;
    @GetMapping("/dashboard") public AjaxResult dashboard() { return AjaxResult.success(service.dashboard()); }
}
