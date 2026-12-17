package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.domain.SysNotice;
import com.zxtk.system.service.ISysNoticeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** 修车铺公告前端与系统公告表之间的字段适配层。 */
@RestController
@RequestMapping("/repairshop/notice")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class RepairshopNoticeController extends BaseController {
    @Autowired private ISysNoticeService service;

    @GetMapping("/list")
    public TableDataInfo list() {
        startPage();
        List<SysNotice> source = service.selectNoticeList(new SysNotice());
        TableDataInfo page = getDataTable(source);
        List<Map<String, Object>> rows = new ArrayList<>();
        for (SysNotice notice : source) rows.add(toView(notice));
        page.setRows(rows);
        return page;
    }

    @PostMapping
    public AjaxResult add(@RequestBody Map<String, Object> body) {
        SysNotice notice = fromBody(body);
        notice.setCreateBy(getUsername());
        return toAjax(service.insertNotice(notice));
    }

    @PutMapping
    public AjaxResult edit(@RequestBody Map<String, Object> body) {
        SysNotice notice = fromBody(body);
        notice.setNoticeId(longValue(body.get("id")));
        notice.setUpdateBy(getUsername());
        return toAjax(service.updateNotice(notice));
    }

    @DeleteMapping("/{ids}")
    public AjaxResult delete(@PathVariable Long[] ids) { return toAjax(service.deleteNoticeByIds(ids)); }

    private static SysNotice fromBody(Map<String, Object> body) {
        SysNotice value = new SysNotice();
        value.setNoticeTitle(text(body.get("title")));
        value.setNoticeType(text(body.get("category")));
        value.setNoticeContent(text(body.get("content")));
        value.setStatus(text(body.get("status")));
        return value;
    }

    private static Map<String, Object> toView(SysNotice notice) {
        Map<String, Object> value = new LinkedHashMap<>();
        value.put("noticeId", notice.getNoticeId());
        value.put("title", notice.getNoticeTitle());
        value.put("category", notice.getNoticeType());
        value.put("content", notice.getNoticeContent());
        value.put("status", notice.getStatus());
        value.put("views", 0);
        value.put("publishTime", notice.getCreateTime());
        return value;
    }
    private static String text(Object value) { return value == null ? null : String.valueOf(value); }
    private static Long longValue(Object value) { return value == null ? null : Long.valueOf(String.valueOf(value)); }
}
