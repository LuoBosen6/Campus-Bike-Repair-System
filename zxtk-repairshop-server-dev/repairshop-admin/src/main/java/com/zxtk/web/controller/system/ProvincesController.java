package com.zxtk.web.controller.system;

import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.zxtk.common.annotation.Log;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.enums.BusinessType;
import com.zxtk.system.domain.Provinces;
import com.zxtk.system.service.IProvincesService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 省级行政区Controller
 * 
 * @author liuyong
 * @date 2026-01-21
 */
 @Api(tags = "行政区Controller")
@RestController
@RequestMapping("/system/provinces")
public class ProvincesController extends BaseController
{
    @Autowired
    private IProvincesService provincesService;

    /**
     * 查询省级行政区列表
     */
     @ApiOperation("查询行政区列表")
    //@PreAuthorize("@ss.hasPermi('system:provinces:list')")
    @GetMapping("/list")
    public TableDataInfo list(Provinces provinces)
    {
        startPage();
        List<Provinces> list = provincesService.selectProvincesList(provinces);
        return getDataTable(list);
    }

    /**
     * 导出省级行政区列表
     */
    //@PreAuthorize("@ss.hasPermi('system:provinces:export')")
    @ApiOperation("导出行政区列表")
    @Log(title = "行政区", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Provinces provinces)
    {
        List<Provinces> list = provincesService.selectProvincesList(provinces);
        ExcelUtil<Provinces> util = new ExcelUtil<Provinces>(Provinces.class);
        util.exportExcel(response, list, "省级行政区数据");
    }

    /**
     * 获取省级行政区详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:provinces:query')")
    @ApiOperation("获取行政区详细信息")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(provincesService.selectProvincesById(id));
    }

    /**
     * 新增省级行政区
     */
    //@PreAuthorize("@ss.hasPermi('system:provinces:add')")
    @ApiOperation("新增行政区")
    @Log(title = "行政区", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Provinces provinces)
    {
        return toAjax(provincesService.insertProvinces(provinces));
    }

    /**
     * 修改省级行政区
     */
   // @PreAuthorize("@ss.hasPermi('system:provinces:edit')")
   @ApiOperation("修改行政区")
    @Log(title = "行政区", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Provinces provinces)
    {
        return toAjax(provincesService.updateProvinces(provinces));
    }

    /**
     * 删除省级行政区
     */
    //@PreAuthorize("@ss.hasPermi('system:provinces:remove')")
    @ApiOperation("删除行政区")
    @Log(title = "行政区", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(provincesService.deleteProvincesByIds(ids));
    }
}
