package com.zxtk.system.dto;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class HandleExceptionsReq {
    @ApiModelProperty(name = "处理记录")
    private String recordId;
    @ApiModelProperty(name = "处理方式")
    private Long handleType;
    @ApiModelProperty(name = "处理记录")
    private String handleRecords;

    @ApiModelProperty(name = "处理用户Id必填")
    private String handleUserId;
    /** 处理人姓名 */
    @ApiModelProperty(name = "处理用户姓名")
    private String handleUserName;

    @ApiModelProperty(name = "处理说明")
    private String handleNote;

}
