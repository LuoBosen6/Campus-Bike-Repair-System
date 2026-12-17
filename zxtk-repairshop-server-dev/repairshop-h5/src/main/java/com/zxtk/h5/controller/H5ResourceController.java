package com.zxtk.h5.controller;

import com.zxtk.common.constant.HttpStatus;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.core.domain.model.LoginUser;
import com.zxtk.common.core.page.TableDataInfo;
import com.zxtk.common.exception.ServiceException;
import com.zxtk.framework.web.service.TokenService;
import com.zxtk.system.domain.ZxtkPrice;
import com.zxtk.system.domain.ZxtkRepairman;
import com.zxtk.system.domain.ZxtkStation;
import com.zxtk.system.service.IZxtkPriceService;
import com.zxtk.system.service.IZxtkStationService;
import com.zxtk.system.service.ZxtkRepairmanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

/**
 * H5 业务资料接口。与管理端 /repairshop/** 分离，避免 H5 Token 越权调用后台接口。
 */
@RestController
@RequestMapping("/h5/resource")
public class H5ResourceController extends BaseController {
    @Autowired private TokenService tokenService;
    @Autowired private IZxtkStationService stationService;
    @Autowired private IZxtkPriceService priceService;
    @Autowired private ZxtkRepairmanService repairmanService;

    @GetMapping("/stations")
    public TableDataInfo stations(ZxtkStation query, HttpServletRequest request) {
        requireH5Role(request, null);
        startPage();
        return getDataTable(stationService.selectZxtkStationList(query));
    }

    @GetMapping("/parts")
    public TableDataInfo parts(ZxtkPrice query, HttpServletRequest request) {
        requireH5Role(request, "master");
        query.setType("1");
        startPage();
        return getDataTable(priceService.selectList(query));
    }

    @GetMapping("/parts/{id}")
    public AjaxResult part(@PathVariable Long id, HttpServletRequest request) {
        requireH5Role(request, "master");
        return success(priceService.selectById(id));
    }

    @PostMapping("/parts")
    public AjaxResult addPart(@RequestBody ZxtkPrice price, HttpServletRequest request) {
        requireH5Role(request, "master");
        price.setType("1");
        return toAjax(priceService.insert(price));
    }

    @PutMapping("/parts")
    public AjaxResult updatePart(@RequestBody ZxtkPrice price, HttpServletRequest request) {
        requireH5Role(request, "master");
        price.setType("1");
        return toAjax(priceService.update(price));
    }

    @DeleteMapping("/parts/{id}")
    public AjaxResult deletePart(@PathVariable Long id, HttpServletRequest request) {
        requireH5Role(request, "master");
        return toAjax(priceService.deleteByIds(new Long[]{id}));
    }

    @GetMapping("/repairmen")
    public TableDataInfo repairmen(ZxtkRepairman query, HttpServletRequest request) {
        requireH5Role(request, "master");
        startPage();
        List<ZxtkRepairman> list = repairmanService.findAllData(query);
        return getDataTable(list);
    }

    @GetMapping("/repairmen/{id}")
    public AjaxResult repairman(@PathVariable Long id, HttpServletRequest request) {
        requireH5Role(request, "master");
        return success(repairmanService.selectById(id));
    }

    @PostMapping("/repairmen")
    public AjaxResult addRepairman(@RequestBody ZxtkRepairman repairman, HttpServletRequest request) {
        // H5-06：师傅账号的新增/删除收敛到管理端，避免任意师傅自助扩权
        throw new ServiceException("师傅账号请在管理端新增", HttpStatus.FORBIDDEN);
    }

    @PutMapping("/repairmen")
    public AjaxResult updateRepairman(@RequestBody ZxtkRepairman repairman, HttpServletRequest request) {
        // H5-01：忽略传入 id，只允许修改当前登录账号，防止改他人手机号接管账号
        LoginUser loginUser = requireH5Role(request, "master");
        repairman.setId(loginUser.getUserId());
        return toAjax(repairmanService.update(repairman));
    }

    @PutMapping("/master/settings")
    public AjaxResult updateOwnSettings(@RequestBody ZxtkRepairman repairman, HttpServletRequest request) {
        LoginUser loginUser = requireH5Role(request, "master");
        repairman.setId(loginUser.getUserId());
        return toAjax(repairmanService.update(repairman));
    }

    @DeleteMapping("/repairmen/{id}")
    public AjaxResult deleteRepairman(@PathVariable Long id, HttpServletRequest request) {
        throw new ServiceException("师傅账号请在管理端删除", HttpStatus.FORBIDDEN);
    }

    private LoginUser requireH5Role(HttpServletRequest request, String requiredRole) {
        LoginUser loginUser = tokenService.getLoginUser(request);
        if (loginUser == null || loginUser.getUserId() == null || loginUser.getUser() == null) {
            throw new ServiceException("未登录或登录已过期", HttpStatus.UNAUTHORIZED);
        }
        String role = loginUser.getUser().getUserType();
        if (!"users".equals(role) && !"master".equals(role)) {
            throw new ServiceException("H5账号角色无效", HttpStatus.FORBIDDEN);
        }
        if (requiredRole != null && !requiredRole.equals(role)) {
            throw new ServiceException("当前账号无权执行该操作", HttpStatus.FORBIDDEN);
        }
        return loginUser;
    }
}
