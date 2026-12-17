package com.zxtk.system.domain.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;
import lombok.Data;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

import java.util.Date;

/**
 * 打卡记录对象 zxtk_attendance_record_history
 *
 * @author zxtk
 * @date 2025-10-30
 */
@Data
public class QueryRecordHistoryReq {
    /**
     * 唯一主键Id
     */
    private String queryTime;

    /**
     * 打卡人员ID
     */
    @Excel(name = "打卡人员ID")
    private String userId;


}
