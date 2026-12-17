package com.zxtk.h5.controller.master;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.constant.HttpStatus;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkReview;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.service.IZxtkReviewService;
import com.zxtk.system.service.IZxtkWorkOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/h5/master")
public class MasterWorkOrderController extends BaseController {
    @Autowired private IZxtkWorkOrderService workOrderService;
    @Autowired private IZxtkReviewService reviewService;
    @Autowired private TokenService tokenService;

    @GetMapping("/workOrder/list")
    public TableDataInfo list(ZxtkWorkOrder query, @RequestParam(defaultValue = "false") boolean available,
                              HttpServletRequest request) {
        if (!available) query.setRepairmanId(userId(request));
        startPage();
        return getDataTable(workOrderService.selectList(query));
    }

    @GetMapping("/workOrder/{id}")
    public AjaxResult detail(@PathVariable Long id, HttpServletRequest request) {
        ZxtkWorkOrder order = workOrderService.selectById(id);
        Long masterId = userId(request);
        if (order.getRepairmanId() != null && !masterId.equals(order.getRepairmanId())) return error("无权查看该工单");
        return success(order);
    }

    @PutMapping("/workOrder/{id}/accept")
    public AjaxResult accept(@PathVariable Long id, HttpServletRequest request) {
        workOrderService.accept(id, userId(request));
        return success("接单成功");
    }

    @PutMapping("/workOrder/{id}/arrive")
    public AjaxResult arrive(@PathVariable Long id, HttpServletRequest request) {
        workOrderService.arrive(id, userId(request));
        return success("已开始维修");
    }

    @PutMapping("/workOrder/{id}/complete")
    public AjaxResult complete(@PathVariable Long id, @RequestBody(required = false) Map<String, Object> body,
                               HttpServletRequest request) {
        String note = body == null || body.get("repairNote") == null ? null : String.valueOf(body.get("repairNote"));
        BigDecimal amount = decimal(body == null ? null : body.get("totalAmount"));
        workOrderService.completeRepair(id, userId(request), note, amount);
        return success("已提交完工");
    }

    @GetMapping("/reviews")
    public TableDataInfo reviews(ZxtkReview query, HttpServletRequest request) {
        query.setRepairmanId(userId(request));
        startPage();
        return getDataTable(reviewService.selectList(query));
    }

    @GetMapping("/bills")
    public TableDataInfo bills(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        params.put("repairmanId", userId(request));
        startPage();
        return getDataTable(workOrderService.selectRevenueList(params));
    }

    /** 账单统计：服务端对全部记录聚合，避免前端只取一页造成收入少算（H-03）。 */
    @GetMapping("/bills/summary")
    public AjaxResult billsSummary(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        params.put("repairmanId", userId(request));
        return success(workOrderService.selectRevenueSummary(params));
    }

    private static final BigDecimal MAX_AMOUNT = new BigDecimal("9999999999.99");

    private static BigDecimal decimal(Object value) {
        if (value == null || "".equals(String.valueOf(value).trim())) return BigDecimal.ZERO;
        String raw = String.valueOf(value).trim();
        // 仅接受普通十进制数字，拒绝科学计数法、负数及非数字字符；上限与精度由 Service 统一校验（H5-10）。
        if (!raw.matches("^\\d+(\\.\\d+)?$")) {
            throw new ServiceException("维修金额格式不正确");
        }
        BigDecimal parsed = new BigDecimal(raw);
        if (parsed.compareTo(MAX_AMOUNT) > 0) {
            throw new ServiceException("维修金额不能超过 " + MAX_AMOUNT.toPlainString());
        }
        return parsed;
    }

    private Long userId(HttpServletRequest request) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null) throw new ServiceException("未登录或登录已过期", HttpStatus.UNAUTHORIZED);
        if (loginUser.getUser() == null || !"master".equals(loginUser.getUser().getUserType())) {
            throw new ServiceException("当前账号不是维修师傅账号", HttpStatus.FORBIDDEN);
        }
        return loginUser.getUserId();
    }
}
