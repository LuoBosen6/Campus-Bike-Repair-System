package com.zxtk.web.controller.admin;

import java.util.List;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.zxtk.common.annotation.Log;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.enums.BusinessType;
import com.zxtk.system.domain.ZxtkStation;
import com.zxtk.system.service.IZxtkStationService;

/**
 * 站点记录Controller
 *
 * @author zxtk
 */
@Api(tags = "站点记录")
@RestController
@RequestMapping("/repairshop/station")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class StationController extends BaseController
{
    @Autowired
    private IZxtkStationService zxtkStationService;

    /**
     * 查询站点记录列表
     */
    @ApiOperation("查询站点记录列表")
    //@PreAuthorize("@ss.hasPermi('repairshop:station:list')")
    @GetMapping("/list")
    public TableDataInfo list(ZxtkStation zxtkStation)
    {
        startPage();
        List<ZxtkStation> list = zxtkStationService.selectZxtkStationList(zxtkStation);
        return getDataTable(list);
    }

    /**
     * 获取站点记录详细信息
     */
    @ApiOperation("获取站点记录详细信息")
    //@PreAuthorize("@ss.hasPermi('repairshop:station:query')")
    @GetMapping("/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(zxtkStationService.selectZxtkStationById(id));
    }

    /**
     * 新增站点记录
     */
    @ApiOperation("新增站点记录")
    //@PreAuthorize("@ss.hasPermi('repairshop:station:add')")
    @Log(title = "站点记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ZxtkStation zxtkStation)
    {
        zxtkStation.setCreateBy(getUsername());
        return toAjax(zxtkStationService.insertZxtkStation(zxtkStation));
    }

    /**
     * 修改站点记录
     */
    @ApiOperation("修改站点记录")
    //@PreAuthorize("@ss.hasPermi('repairshop:station:edit')")
    @Log(title = "站点记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ZxtkStation zxtkStation)
    {
        zxtkStation.setUpdateBy(getUsername());
        return toAjax(zxtkStationService.updateZxtkStation(zxtkStation));
    }

    /**
     * 删除站点记录
     */
    @ApiOperation("删除站点记录")
    //@PreAuthorize("@ss.hasPermi('repairshop:station:remove')")
    @Log(title = "站点记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(zxtkStationService.deleteZxtkStationByIds(ids));
    }
}
