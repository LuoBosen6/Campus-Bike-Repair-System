package com.zxtk.system.domain.vo;

import com.alibaba.fastjson2.JSON;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

@Data
public class WarningRuleDto {
    @ApiModelProperty(value = "几次未打卡变成紧急预警")
    private Long noCheckInNumToImport;
    @ApiModelProperty(value = "打卡时间过了多长时间给学生进行消息推送")
    private String userMessagePushBeforeTime;
    @ApiModelProperty(value = "管理员消息推送时间例如：8:00")
    private String managerMessagePushBeforeTime;
    @ApiModelProperty(value = "学员应打卡次数")
    private Long cheInNum;

    public static void main(String[] args) {
        WarningRuleDto warningRuleDto = new WarningRuleDto();
        warningRuleDto.setNoCheckInNumToImport(1L);
        warningRuleDto.setUserMessagePushBeforeTime("1");
        warningRuleDto.setManagerMessagePushBeforeTime("1");
        warningRuleDto.setCheInNum(5L);
        System.out.println(JSON.toJSONString(warningRuleDto));
    }
}

