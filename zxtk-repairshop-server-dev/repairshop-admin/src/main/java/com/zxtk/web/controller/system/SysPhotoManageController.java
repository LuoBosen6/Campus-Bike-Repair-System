package com.zxtk.web.controller.system;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.zxtk.system.domain.SysPhoto;
import com.zxtk.system.service.ISysPhotoService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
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
import com.zxtk.system.domain.SysPhotoManage;
import com.zxtk.system.service.ISysPhotoManageService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 相册管理Controller
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Api(tags = "相册管理")
@RestController
@RequestMapping("/system/manage")
public class SysPhotoManageController extends BaseController {
    @Autowired
    private ISysPhotoManageService sysPhotoManageService;

    @Autowired
    private ISysPhotoService sysPhotoService;

    /**
     * 查询相册管理列表
     */
    ////@PreAuthorize("@ss.hasPermi('system:manage:list')")
    @ApiOperation("查询相册管理列表")
    @GetMapping("/list")
    public TableDataInfo list(SysPhotoManage sysPhotoManage) {
        startPage();
        List<SysPhotoManage> list = sysPhotoManageService.selectSysPhotoManageList(sysPhotoManage);
        if (null != list && list.size() > 0) {
            for (int i = 0; i < list.size(); i++) {
                Long photoTotal = sysPhotoService.countByPhotoManageId(list.get(i).getPhotoManageId());
                String photoFirstUrl = sysPhotoService.urlByPhotoManageId(list.get(i).getPhotoManageId());
                List<SysPhoto> sysPhotoList = sysPhotoService.ListByPhotoManageId(list.get(i).getPhotoManageId());
                list.get(i).setPhotoTotal(photoTotal);
                list.get(i).setPhotoFirstUrl(photoFirstUrl);
                list.get(i).setSysPhotoList(sysPhotoList);
            }
        }

        return getDataTable(list);
    }

    /**
     * 导出相册管理列表
     */
    //@PreAuthorize("@ss.hasPermi('system:manage:export')")
    @ApiOperation("导出相册管理列表")
    @Log(title = "相册管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysPhotoManage sysPhotoManage) {
        List<SysPhotoManage> list = sysPhotoManageService.selectSysPhotoManageList(sysPhotoManage);
        ExcelUtil<SysPhotoManage> util = new ExcelUtil<SysPhotoManage>(SysPhotoManage.class);
        util.exportExcel(response, list, "相册管理数据");
    }

    /**
     * 获取相册管理详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:manage:query')")
    @ApiOperation("获取相册管理详细信息")
    @GetMapping(value = "/{photoManageId}")
    public AjaxResult getInfo(@PathVariable("photoManageId") Long photoManageId) {
        return success(sysPhotoManageService.selectSysPhotoManageByPhotoManageId(photoManageId));
    }

    /**
     * 新增相册管理
     */
    //@PreAuthorize("@ss.hasPermi('system:manage:add')")
    @ApiOperation("新增相册管理")
    @Log(title = "相册管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysPhotoManage sysPhotoManage) {
        return toAjax(sysPhotoManageService.insertSysPhotoManage(sysPhotoManage));
    }

    /**
     * 修改相册管理
     */
    //@PreAuthorize("@ss.hasPermi('system:manage:edit')")
    @ApiOperation("修改相册管理")
    @Log(title = "相册管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysPhotoManage sysPhotoManage) {
        return toAjax(sysPhotoManageService.updateSysPhotoManage(sysPhotoManage));
    }

    /**
     * 删除相册管理
     */
    //@PreAuthorize("@ss.hasPermi('system:manage:remove')")
    @ApiOperation("删除相册管理")
    @Log(title = "相册管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{photoManageIds}")
    public AjaxResult remove(@PathVariable Long[] photoManageIds) {
        return toAjax(sysPhotoManageService.deleteSysPhotoManageByPhotoManageIds(photoManageIds));
    }
}
