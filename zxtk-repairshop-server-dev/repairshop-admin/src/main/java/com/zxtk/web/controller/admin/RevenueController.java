package com.zxtk.web.controller.admin;

import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.system.service.IZxtkWorkOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/repairshop/revenue")
@org.springframework.security.access.prepost.PreAuthorize("@ss.hasRole('admin')")
public class RevenueController extends BaseController {
    @Autowired private IZxtkWorkOrderService service;
    @GetMapping("/list") public TableDataInfo list(@RequestParam Map<String, Object> params) { startPage(); return getDataTable(service.selectRevenueList(params)); }
    @GetMapping("/export")
    public void export(@RequestParam Map<String, Object> params, HttpServletResponse response) throws IOException {
        List<Map<String, Object>> rows = service.selectRevenueList(params);
        response.setContentType("text/csv;charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=revenue.csv");
        StringBuilder sb = new StringBuilder("流水号,入账时间,收益类型,关联工单,维修师傅,金额,状态\r\n");
        for (Map<String, Object> row : rows) {
            sb.append(csv(row.get("id"))).append(',').append(csv(row.get("time"))).append(',')
                    .append(csv(row.get("type"))).append(',').append(csv(row.get("orderId"))).append(',')
                    .append(csv(row.get("repairer"))).append(',').append(csv(row.get("amount"))).append(',')
                    .append(csv(row.get("status"))).append("\r\n");
        }
        // OutputStream 与 Writer 不能混用：统一走 OutputStream，先写 UTF-8 BOM 再写正文
        response.getOutputStream().write(new byte[]{(byte) 0xEF, (byte) 0xBB, (byte) 0xBF});
        response.getOutputStream().write(sb.toString().getBytes(StandardCharsets.UTF_8));
        response.getOutputStream().flush();
    }
    @GetMapping("/{id}") public AjaxResult detail(@PathVariable Long id) {
        Map<String, Object> params = new HashMap<>();
        for (Map<String, Object> row : service.selectRevenueList(params)) {
            if (String.valueOf(id).equals(String.valueOf(row.get("revenueId")))) return success(row);
        }
        return error("收益记录不存在");
    }

    private static String csv(Object value) {
        String text = value == null ? "" : String.valueOf(value);
        return "\"" + text.replace("\"", "\"\"") + "\"";
    }
}
