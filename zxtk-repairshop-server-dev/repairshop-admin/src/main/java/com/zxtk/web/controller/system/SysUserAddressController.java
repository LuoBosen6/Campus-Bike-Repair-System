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
import com.zxtk.system.domain.SysUserAddress;
import com.zxtk.system.service.ISysUserAddressService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 用户地址Controller
 * 
 * @author liuyong
 * @date 2026-01-13
 */
 @Api(tags = "用户地址Controller")
@RestController
@RequestMapping("/system/userAddress")
public class SysUserAddressController extends BaseController
{
    @Autowired
    private ISysUserAddressService sysUserAddressService;

    /**
     * 查询用户地址列表
     */
     @ApiOperation("查询用户地址列表")
    //@PreAuthorize("@ss.hasPermi('system:address:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysUserAddress sysUserAddress)
    {
        startPage();
        List<SysUserAddress> list = sysUserAddressService.selectSysUserAddressList(sysUserAddress);
        return getDataTable(list);
    }

    /**
     * 导出用户地址列表
     */
    //@PreAuthorize("@ss.hasPermi('system:address:export')")
    @ApiOperation("导出用户地址列表")
    @Log(title = "用户地址", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysUserAddress sysUserAddress)
    {
        List<SysUserAddress> list = sysUserAddressService.selectSysUserAddressList(sysUserAddress);
        ExcelUtil<SysUserAddress> util = new ExcelUtil<SysUserAddress>(SysUserAddress.class);
        util.exportExcel(response, list, "用户地址数据");
    }

    /**
     * 获取用户地址详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:address:query')")
    @ApiOperation("获取用户地址详细信息")
    @GetMapping(value = "/{userAddressId}")
    public AjaxResult getInfo(@PathVariable("userAddressId") Long userAddressId)
    {
        return success(sysUserAddressService.selectSysUserAddressByUserAddressId(userAddressId));
    }

    /**
     * 新增用户地址
     */
    //@PreAuthorize("@ss.hasPermi('system:address:add')")
    @ApiOperation("新增用户地址")
    @Log(title = "用户地址", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysUserAddress sysUserAddress)
    {
        return toAjax(sysUserAddressService.insertSysUserAddress(sysUserAddress));
    }

    /**
     * 修改用户地址
     */
   // @PreAuthorize("@ss.hasPermi('system:address:edit')")
   @ApiOperation("修改用户地址")
    @Log(title = "用户地址", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysUserAddress sysUserAddress)
    {
        return toAjax(sysUserAddressService.updateSysUserAddress(sysUserAddress));
    }

    /**
     * 删除用户地址
     */
    //@PreAuthorize("@ss.hasPermi('system:address:remove')")
    @ApiOperation("删除用户地址")
    @Log(title = "用户地址", businessType = BusinessType.DELETE)
	@DeleteMapping("/{userAddressIds}")
    public AjaxResult remove(@PathVariable Long[] userAddressIds)
    {
        return toAjax(sysUserAddressService.deleteSysUserAddressByUserAddressIds(userAddressIds));
    }
}
