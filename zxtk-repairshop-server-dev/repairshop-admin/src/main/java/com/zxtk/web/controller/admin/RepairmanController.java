package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.ZxtkRepairman;
import com.zxtk.system.domain.ZxtkStation;
import com.zxtk.system.service.ZxtkRepairmanService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;


@Api(tags = "维修人员管理")
@RestController
@RequestMapping("/repairshop/repairman")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class RepairmanController extends BaseController {
    @Autowired
    private ZxtkRepairmanService zxtkRepairmanService;

    @ApiOperation("查询维修人员列表")
    @GetMapping("/list")
    public TableDataInfo list(ZxtkRepairman zxtkRepairman) {
        startPage();
        List<ZxtkRepairman> list = zxtkRepairmanService.findAllData(zxtkRepairman);
        return getDataTable(list);
    }

    @ApiOperation("查询维修人员详情")
    @GetMapping("/{id}")
    public AjaxResult detail(@PathVariable Long id) {
        return AjaxResult.success(zxtkRepairmanService.selectById(id));
    }

    @ApiOperation("添加维修人员")
    @PostMapping
    public AjaxResult insert(@RequestBody ZxtkRepairman zxtkRepairman) {
        int rows = zxtkRepairmanService.insert(zxtkRepairman);
        if (rows > 0) {
            return AjaxResult.success("添加维修人员成功");
        }
        return AjaxResult.error("添加维修人员失败");
    }
    @ApiOperation("修改维修人员")
    @PutMapping
    public AjaxResult update(@RequestBody ZxtkRepairman zxtkRepairman) {
        int rows = zxtkRepairmanService.update(zxtkRepairman);
        if (rows > 0) {
            return AjaxResult.success("更新成功");
        }
        return AjaxResult.error("更新失败");
    }
    @ApiOperation("删除维修人员")
    @DeleteMapping("{id}")
    public AjaxResult delete(@PathVariable Long id) {
        int rows = zxtkRepairmanService.delete(id);
        if (rows > 0) {
            return AjaxResult.success("操作成功");
        }
        return AjaxResult.error("删除失败请重试");

    }
}
