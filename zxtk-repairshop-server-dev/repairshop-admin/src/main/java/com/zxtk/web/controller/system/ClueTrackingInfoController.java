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
import com.zxtk.system.domain.ClueTrackingInfo;
import com.zxtk.system.service.IClueTrackingInfoService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 跟踪记录Controller
 * 
 * @author liuyong
 * @date 2026-01-22
 */
 @Api(tags = "跟踪记录Controller")
@RestController
@RequestMapping("/system/clueTracking")
public class ClueTrackingInfoController extends BaseController
{
    @Autowired
    private IClueTrackingInfoService clueTrackingInfoService;

    /**
     * 查询跟踪记录列表
     */
     @ApiOperation("查询跟踪记录列表")
    //@PreAuthorize("@ss.hasPermi('system:info:list')")
    @GetMapping("/list")
    public TableDataInfo list(ClueTrackingInfo clueTrackingInfo)
    {
        startPage();
        List<ClueTrackingInfo> list = clueTrackingInfoService.selectClueTrackingInfoList(clueTrackingInfo);
        return getDataTable(list);
    }

    /**
     * 导出跟踪记录列表
     */
    //@PreAuthorize("@ss.hasPermi('system:info:export')")
    @ApiOperation("导出跟踪记录列表")
    @Log(title = "跟踪记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ClueTrackingInfo clueTrackingInfo)
    {
        List<ClueTrackingInfo> list = clueTrackingInfoService.selectClueTrackingInfoList(clueTrackingInfo);
        ExcelUtil<ClueTrackingInfo> util = new ExcelUtil<ClueTrackingInfo>(ClueTrackingInfo.class);
        util.exportExcel(response, list, "跟踪记录数据");
    }

    /**
     * 获取跟踪记录详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:info:query')")
    @ApiOperation("获取跟踪记录详细信息")
    @GetMapping(value = "/{clueTrackingInfoId}")
    public AjaxResult getInfo(@PathVariable("clueTrackingInfoId") Long clueTrackingInfoId)
    {
        return success(clueTrackingInfoService.selectClueTrackingInfoByClueTrackingInfoId(clueTrackingInfoId));
    }

    /**
     * 新增跟踪记录
     */
    //@PreAuthorize("@ss.hasPermi('system:info:add')")
    @ApiOperation("新增跟踪记录")
    @Log(title = "跟踪记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ClueTrackingInfo clueTrackingInfo)
    {
        return toAjax(clueTrackingInfoService.insertClueTrackingInfo(clueTrackingInfo));
    }

    /**
     * 修改跟踪记录
     */
   // @PreAuthorize("@ss.hasPermi('system:info:edit')")
   @ApiOperation("修改跟踪记录")
    @Log(title = "跟踪记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ClueTrackingInfo clueTrackingInfo)
    {
        return toAjax(clueTrackingInfoService.updateClueTrackingInfo(clueTrackingInfo));
    }

    /**
     * 删除跟踪记录
     */
    //@PreAuthorize("@ss.hasPermi('system:info:remove')")
    @ApiOperation("删除跟踪记录")
    @Log(title = "跟踪记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{clueTrackingInfoIds}")
    public AjaxResult remove(@PathVariable Long[] clueTrackingInfoIds)
    {
        return toAjax(clueTrackingInfoService.deleteClueTrackingInfoByClueTrackingInfoIds(clueTrackingInfoIds));
    }
}
