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
import com.zxtk.system.domain.SysPhoto;
import com.zxtk.system.service.ISysPhotoService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 照片Controller
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Api(tags = "照片管理")
@RestController
@RequestMapping("/system/photo")
public class SysPhotoController extends BaseController {
    @Autowired
    private ISysPhotoService sysPhotoService;

    /**
     * 查询照片列表
     */
    @ApiOperation("查询照片列表")
    //@PreAuthorize("@ss.hasPermi('system:photo:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysPhoto sysPhoto) {
        startPage();
        List<SysPhoto> list = sysPhotoService.selectSysPhotoList(sysPhoto);
        return getDataTable(list);
    }

    /**
     * 导出照片列表
     */
    //@PreAuthorize("@ss.hasPermi('system:photo:export')")
    @ApiOperation("导出照片列表")
    @Log(title = "照片", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysPhoto sysPhoto) {
        List<SysPhoto> list = sysPhotoService.selectSysPhotoList(sysPhoto);
        ExcelUtil<SysPhoto> util = new ExcelUtil<SysPhoto>(SysPhoto.class);
        util.exportExcel(response, list, "照片数据");
    }

    /**
     * 获取照片详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:photo:query')")
    @ApiOperation("获取照片详细信息")
    @GetMapping(value = "/{photoId}")
    public AjaxResult getInfo(@PathVariable("photoId") Long photoId) {
        return success(sysPhotoService.selectSysPhotoByPhotoId(photoId));
    }

    /**
     * 新增照片
     */
    //@PreAuthorize("@ss.hasPermi('system:photo:add')")
    @ApiOperation("新增照片")
    @Log(title = "照片", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysPhoto sysPhoto) {
        return toAjax(sysPhotoService.insertSysPhoto(sysPhoto));
    }

    /**
     * 修改照片
     */
    // @PreAuthorize("@ss.hasPermi('system:photo:edit')")
    @ApiOperation("修改照片")
    @Log(title = "照片", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysPhoto sysPhoto) {
        return toAjax(sysPhotoService.updateSysPhoto(sysPhoto));
    }

    /**
     * 删除照片
     */
    //@PreAuthorize("@ss.hasPermi('system:photo:remove')")
    @ApiOperation("删除照片")
    @Log(title = "照片", businessType = BusinessType.DELETE)
    @DeleteMapping("/{photoIds}")
    public AjaxResult remove(@PathVariable Long[] photoIds) {
        return toAjax(sysPhotoService.deleteSysPhotoByPhotoIds(photoIds));
    }
}
