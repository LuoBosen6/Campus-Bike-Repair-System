package com.zxtk.web.controller.admin;

import com.dtflys.forest.annotation.Get;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.utils.SecurityUtils;
import com.zxtk.system.domain.ZxtkFeedback;
import com.zxtk.system.service.ZxtkFeedbackService;
import io.swagger.annotations.Api;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Api(tags = "反馈管理")
@RestController
@RequestMapping("/repairshop/feedback")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class FeedbackController  extends BaseController {
    @Autowired
    private ZxtkFeedbackService zxtkFeedbackService;


    @GetMapping("/list")
    public TableDataInfo list(ZxtkFeedback feedback) {
        startPage();
        List<ZxtkFeedback> list =zxtkFeedbackService.selectAll(feedback);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult insert(@RequestBody ZxtkFeedback feedback) {
        Long userId = SecurityUtils.getUserId();
        feedback.setUserId(userId);
        int rows = zxtkFeedbackService.insert(feedback);
        if (rows > 0) {
            return AjaxResult.success("操作成功～");
        }
        return AjaxResult.error("操作失败~");
    }
}
