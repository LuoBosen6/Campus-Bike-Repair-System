package com.zxtk.web.controller.system;

import com.zxtk.system.domain.SysNotice;
import com.zxtk.system.service.ISysNoticeService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
import com.zxtk.system.domain.SysPersonNotice;
import com.zxtk.system.service.ISysPersonNoticeService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;

/**
 * 个人通知公告Controller
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Api(tags = "个人通知公告Controller")
@RestController
@RequestMapping("/system/personNotice")
public class SysPersonNoticeController extends BaseController {
    @Autowired
    private ISysPersonNoticeService sysPersonNoticeService;

    @Autowired
    private ISysNoticeService noticeService;


    /**
     * 查询个人通知公告列表
     */
    @ApiOperation("查询个人通知公告列表")
    //@PreAuthorize("@ss.hasPermi('system:notice:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysPersonNotice sysPersonNotice) {
        startPage();
        List<SysPersonNotice> list = sysPersonNoticeService.selectSysPersonNoticeList(sysPersonNotice);

        if (null != list && !list.isEmpty()) {
            for (int i = 0; i < list.size(); i++) {
                SysNotice sysNotice = noticeService.selectNoticeById(list.get(i).getNoticeId());
                list.get(i).setNoticeTitle(sysNotice.getNoticeTitle());
                list.get(i).setNoticeContent(sysNotice.getNoticeContent());
            }

        }

        return getDataTable(list);
    }

    /**
     * 查询个人通知公告统计
     */
    @ApiOperation("首页查询个人通知公告统计")
    //@PreAuthorize("@ss.hasPermi('system:notice:list')")
    @GetMapping("/count")
    public AjaxResult countlist(SysPersonNotice sysPersonNotice) {

        sysPersonNotice.setStatus("0");
        Long total = sysPersonNoticeService.totalByUserId(sysPersonNotice);
        sysPersonNotice.setNoticeType("01");
        Long govnotice = sysPersonNoticeService.totalByUserId(sysPersonNotice);
        sysPersonNotice.setNoticeType("02");
        Long sysnotice = sysPersonNoticeService.totalByUserId(sysPersonNotice);

        sysPersonNotice.setStatus(null);
        sysPersonNotice.setNoticeType(null);
        List<SysPersonNotice> noticelist = sysPersonNoticeService.selectSysPersonNoticeList(sysPersonNotice);

        if (null != noticelist && !noticelist.isEmpty()) {
            for (int i = 0; i < noticelist.size(); i++) {
                SysNotice sysNotice = noticeService.selectNoticeById(noticelist.get(i).getNoticeId());
                noticelist.get(i).setNoticeTitle(sysNotice.getNoticeTitle());
                noticelist.get(i).setNoticeContent(sysNotice.getNoticeContent());
            }

        }

        Map<String, Object> count = new HashMap<>();

        count.put("total", total);
        count.put("govnotice", govnotice);
        count.put("sysnotice", sysnotice);
        count.put("noticelist", noticelist);


        return AjaxResult.success(count);
    }

    /**
     * 导出个人通知公告列表
     */
    //@PreAuthorize("@ss.hasPermi('system:notice:export')")
    @ApiOperation("导出个人通知公告列表")
    @Log(title = "个人通知公告", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysPersonNotice sysPersonNotice) {
        List<SysPersonNotice> list = sysPersonNoticeService.selectSysPersonNoticeList(sysPersonNotice);
        ExcelUtil<SysPersonNotice> util = new ExcelUtil<SysPersonNotice>(SysPersonNotice.class);
        util.exportExcel(response, list, "个人通知公告数据");
    }

    /**
     * 获取个人通知公告详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:notice:query')")
    @ApiOperation("获取个人通知公告详细信息")
    @GetMapping(value = "/{personNoticeId}")
    public AjaxResult getInfo(@PathVariable("personNoticeId") Integer personNoticeId) {
        return success(sysPersonNoticeService.selectSysPersonNoticeByPersonNoticeId(personNoticeId));
    }

    /**
     * 新增个人通知公告
     */
    //@PreAuthorize("@ss.hasPermi('system:notice:add')")
    @ApiOperation("新增个人通知公告")
    @Log(title = "个人通知公告", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysPersonNotice sysPersonNotice) {
        return toAjax(sysPersonNoticeService.insertSysPersonNotice(sysPersonNotice));
    }

    /**
     * 修改个人通知公告
     */
    // @PreAuthorize("@ss.hasPermi('system:notice:edit')")
    @ApiOperation("修改个人通知公告")
    @Log(title = "个人通知公告", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysPersonNotice sysPersonNotice) {
        return toAjax(sysPersonNoticeService.updateSysPersonNotice(sysPersonNotice));
    }

    /**
     * 删除个人通知公告
     */
    //@PreAuthorize("@ss.hasPermi('system:notice:remove')")
    @ApiOperation("删除个人通知公告")
    @Log(title = "个人通知公告", businessType = BusinessType.DELETE)
    @DeleteMapping("/{personNoticeIds}")
    public AjaxResult remove(@PathVariable Integer[] personNoticeIds) {
        return toAjax(sysPersonNoticeService.deleteSysPersonNoticeByPersonNoticeIds(personNoticeIds));
    }
}
