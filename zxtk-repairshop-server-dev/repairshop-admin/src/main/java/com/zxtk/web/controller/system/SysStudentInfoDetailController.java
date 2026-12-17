package com.zxtk.web.controller.system;

import com.zxtk.system.domain.vo.ZxtkAttendanceUsersImport;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

import org.springframework.core.io.Resource;
import org.springframework.core.io.ResourceLoader;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.zxtk.common.annotation.Log;
import com.zxtk.common.core.controller.BaseController;
import com.zxtk.common.core.domain.AjaxResult;
import com.zxtk.common.enums.BusinessType;
import com.zxtk.system.domain.SysStudentInfoDetail;
import com.zxtk.system.service.ISysStudentInfoDetailService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;
import org.springframework.web.multipart.MultipartFile;

/**
 * 考试院数据Controller
 *
 * @author liuyong
 * @date 2026-01-21
 */
@Api(tags = "考试院数据Controller")
@RestController
@RequestMapping("/system/studentInfoDetail")
public class SysStudentInfoDetailController extends BaseController {
    @Autowired
    private ISysStudentInfoDetailService sysStudentInfoDetailService;

    @Autowired
    private ResourceLoader resourceLoader;

    /**
     * 查询考试院数据列表
     */
    @ApiOperation("查询考试院数据列表")
    //@PreAuthorize("@ss.hasPermi('system:detail:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysStudentInfoDetail sysStudentInfoDetail) {
        startPage();
        List<SysStudentInfoDetail> list =
            sysStudentInfoDetailService.selectSysStudentInfoDetailList(sysStudentInfoDetail);
        return getDataTable(list);
    }

    /**
     * 导出考试院数据列表
     */
    //@PreAuthorize("@ss.hasPermi('system:detail:export')")
    @ApiOperation("导出考试院数据列表")
    @Log(title = "考试院数据", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysStudentInfoDetail sysStudentInfoDetail) {
        List<SysStudentInfoDetail> list =
            sysStudentInfoDetailService.selectSysStudentInfoDetailList(sysStudentInfoDetail);
        ExcelUtil<SysStudentInfoDetail> util = new ExcelUtil<SysStudentInfoDetail>(SysStudentInfoDetail.class);
        util.exportExcel(response, list, "考试院数据数据");
    }

    /**
     * 获取考试院数据详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:detail:query')")
    @ApiOperation("获取考试院数据详细信息")
    @GetMapping(value = "/{studentInfoDetailId}")
    public AjaxResult getInfo(@PathVariable("studentInfoDetailId") Long studentInfoDetailId) {
        return success(
            sysStudentInfoDetailService.selectSysStudentInfoDetailByStudentInfoDetailId(studentInfoDetailId));
    }

    /**
     * 新增考试院数据
     */
    //@PreAuthorize("@ss.hasPermi('system:detail:add')")
    @ApiOperation("新增考试院数据")
    @Log(title = "考试院数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysStudentInfoDetail sysStudentInfoDetail) {
        return toAjax(sysStudentInfoDetailService.insertSysStudentInfoDetail(sysStudentInfoDetail));
    }

    /**
     * 修改考试院数据
     */
    // @PreAuthorize("@ss.hasPermi('system:detail:edit')")
    @ApiOperation("修改考试院数据")
    @Log(title = "考试院数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysStudentInfoDetail sysStudentInfoDetail) {
        return toAjax(sysStudentInfoDetailService.updateSysStudentInfoDetail(sysStudentInfoDetail));
    }

    /**
     * 删除考试院数据
     */
    //@PreAuthorize("@ss.hasPermi('system:detail:remove')")
    @ApiOperation("删除考试院数据")
    @Log(title = "考试院数据", businessType = BusinessType.DELETE)
    @DeleteMapping("/{studentInfoDetailIds}")
    public AjaxResult remove(@PathVariable Long[] studentInfoDetailIds) {
        return toAjax(
            sysStudentInfoDetailService.deleteSysStudentInfoDetailByStudentInfoDetailIds(studentInfoDetailIds));
    }

    @ApiOperation("考试院考生数据模版下载")
    @PostMapping("/importTemplate")
    public void importTemplate(HttpServletResponse response) {
        try {
            String TARGET_EXCEL_FILE = "考试院考生数据导入模板.xlsx";
            // 加载resource目录下的指定Excel文件
            Resource resource = resourceLoader.getResource("classpath:" + TARGET_EXCEL_FILE);
            // 设置响应头信息
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            // 对文件名进行UTF-8编码，解决中文乱码问题
            String encodedFileName = URLEncoder.encode(TARGET_EXCEL_FILE, "UTF-8");
            response.setHeader(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + encodedFileName + "\"");
            response.setContentLength((int)resource.contentLength());
            response.setCharacterEncoding("utf-8");
            // 读取文件并写入响应流
            try (InputStream in = resource.getInputStream(); OutputStream out = response.getOutputStream()) {

                byte[] buffer = new byte[1024];
                int bytesRead;
                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
                out.flush();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    /**
     * 导入数据
     */
    @ApiOperation("导入考试院学生数据")
    @PostMapping(value = "/importData", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @ResponseBody
    public AjaxResult importData(@RequestPart("file") MultipartFile file) throws Exception {
        if (file.isEmpty()) {
            return error("导入数据不能为空");
        }
        ExcelUtil<SysStudentInfoDetail> util = new ExcelUtil<SysStudentInfoDetail>(SysStudentInfoDetail.class);
        List<SysStudentInfoDetail> userList = util.importExcel(file.getInputStream());
        String message = sysStudentInfoDetailService.importSysStudentInfoDetail(userList);
        return AjaxResult.success(message);
    }
}
