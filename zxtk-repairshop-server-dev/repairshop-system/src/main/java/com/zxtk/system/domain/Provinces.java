package com.zxtk.system.domain;

import lombok.Data;
import io.swagger.v3.oas.annotations.media.Schema;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.zxtk.common.annotation.Excel;
import com.zxtk.common.core.domain.BaseEntity;

/**
 * 省级行政区对象 provinces
 * 
 * @author liuyong
 * @date 2026-01-21
 */
@Schema(description = "省级行政区对象")
@Data
public class Provinces extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    @Schema(description = "${comment}")
    private Long id;

    /** 行政区编码 */
    @Excel(name = "行政区编码")
    @Schema(description = "行政区编码")
    private Long type;

    /** 行政区编码 */
    @Excel(name = "行政区编码")
    @Schema(description = "行政区编码")
    private String extId;

    /** 行政区名称 */
    @Excel(name = "行政区名称")
    @Schema(description = "行政区名称")
    private String extName;

    /** 父级id */
    @Excel(name = "父级id")
    @Schema(description = "父级id")
    private Long parentId;

    /** 行政区名称拼音 */
    @Excel(name = "行政区名称拼音")
    @Schema(description = "行政区名称拼音")
    private String pinyin;

    /** 行政区名称拼音 */
    @Excel(name = "行政区名称拼音")
    @Schema(description = "行政区名称拼音")
    private String pinyinPrefix;

    /** 行政区名称简称 */
    @Excel(name = "行政区名称简称")
    @Schema(description = "行政区名称简称")
    private String name;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setType(Long type) 
    {
        this.type = type;
    }

    public Long getType() 
    {
        return type;
    }

    public void setExtId(String extId) 
    {
        this.extId = extId;
    }

    public String getExtId() 
    {
        return extId;
    }

    public void setExtName(String extName) 
    {
        this.extName = extName;
    }

    public String getExtName() 
    {
        return extName;
    }

    public void setParentId(Long parentId) 
    {
        this.parentId = parentId;
    }

    public Long getParentId() 
    {
        return parentId;
    }

    public void setPinyin(String pinyin) 
    {
        this.pinyin = pinyin;
    }

    public String getPinyin() 
    {
        return pinyin;
    }

    public void setPinyinPrefix(String pinyinPrefix) 
    {
        this.pinyinPrefix = pinyinPrefix;
    }

    public String getPinyinPrefix() 
    {
        return pinyinPrefix;
    }

    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("id", getId())
            .append("type", getType())
            .append("extId", getExtId())
            .append("extName", getExtName())
            .append("parentId", getParentId())
            .append("pinyin", getPinyin())
            .append("pinyinPrefix", getPinyinPrefix())
            .append("remark", getRemark())
            .append("name", getName())
            .toString();
    }
}
