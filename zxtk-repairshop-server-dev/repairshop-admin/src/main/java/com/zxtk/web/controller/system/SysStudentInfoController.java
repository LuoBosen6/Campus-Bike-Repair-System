package com.zxtk.web.controller.system;

import com.zxtk.system.domain.SysStudentInfoDetail;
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
import com.zxtk.system.domain.SysStudentInfo;
import com.zxtk.system.service.ISysStudentInfoService;
import com.zxtk.common.utils.poi.ExcelUtil;
import com.zxtk.common.core.page.TableDataInfo;
import org.springframework.web.multipart.MultipartFile;

/**
 * 信息采集Controller
 *
 * @author liuyong
 * @date 2026-01-13
 */
@Api(tags = "信息采集Controller")
@RestController
@RequestMapping("/system/studentInfo")
public class SysStudentInfoController extends BaseController {
    @Autowired
    private ISysStudentInfoService sysStudentInfoService;

    @Autowired
    private ResourceLoader resourceLoader;

    /**
     * 查询信息采集列表
     */
    @ApiOperation("查询信息采集列表")
    //@PreAuthorize("@ss.hasPermi('system:info:list')")
    @GetMapping("/list")
    public TableDataInfo list(SysStudentInfo sysStudentInfo) {
        startPage();
        List<SysStudentInfo> list = sysStudentInfoService.selectSysStudentInfoList(sysStudentInfo);
        return getDataTable(list);
    }

    /**
     * 导出信息采集列表
     */
    //@PreAuthorize("@ss.hasPermi('system:info:export')")
    @ApiOperation("导出信息采集列表")
    @Log(title = "信息采集", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysStudentInfo sysStudentInfo) {
        List<SysStudentInfo> list = sysStudentInfoService.selectSysStudentInfoList(sysStudentInfo);
        ExcelUtil<SysStudentInfo> util = new ExcelUtil<SysStudentInfo>(SysStudentInfo.class);
        util.exportExcel(response, list, "信息采集数据");
    }

    /**
     * 获取信息采集详细信息
     */
    //@PreAuthorize("@ss.hasPermi('system:info:query')")
    @ApiOperation("获取信息采集详细信息")
    @GetMapping(value = "/{studentInfoId}")
    public AjaxResult getInfo(@PathVariable("studentInfoId") Long studentInfoId) {
        return success(sysStudentInfoService.selectSysStudentInfoByStudentInfoId(studentInfoId));
    }

    /**
     * 新增信息采集
     */
    //@PreAuthorize("@ss.hasPermi('system:info:add')")
    @ApiOperation("新增信息采集")
    @Log(title = "信息采集", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SysStudentInfo sysStudentInfo) {
        return toAjax(sysStudentInfoService.insertSysStudentInfo(sysStudentInfo));
    }

    /**
     * 修改信息采集
     */
    // @PreAuthorize("@ss.hasPermi('system:info:edit')")
    @ApiOperation("修改信息采集")
    @Log(title = "信息采集", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SysStudentInfo sysStudentInfo) {
        return toAjax(sysStudentInfoService.updateSysStudentInfo(sysStudentInfo));
    }

    /**
     * 删除信息采集
     */
    //@PreAuthorize("@ss.hasPermi('system:info:remove')")
    @ApiOperation("删除信息采集")
    @Log(title = "信息采集", businessType = BusinessType.DELETE)
    @DeleteMapping("/{studentInfoIds}")
    public AjaxResult remove(@PathVariable Long[] studentInfoIds) {
        return toAjax(sysStudentInfoService.deleteSysStudentInfoByStudentInfoIds(studentInfoIds));
    }

    @ApiOperation("学生数据模板下载")
    @PostMapping("/importTemplate")
    public void importTemplate(HttpServletResponse response) {
        try {
            String TARGET_EXCEL_FILE = "学生数据导入模板.xlsx";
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
    @ApiOperation("导入学生数据")
    @PostMapping(value = "/importData", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @ResponseBody
    public AjaxResult importData(@RequestPart("file") MultipartFile file) throws Exception {
        if (file.isEmpty()) {
            return error("导入数据不能为空");
        }
        ExcelUtil<SysStudentInfo> util = new ExcelUtil<SysStudentInfo>(SysStudentInfo.class);
        List<SysStudentInfo> userList = util.importExcel(file.getInputStream());
        String message = sysStudentInfoService.importSysStudentInfo(userList);
        return AjaxResult.success(message);
    }

}
