package com.zxtk.system.domain.dto;

import java.io.Serializable;
import java.util.Map;

/**
 * @projectName: zxtk-vehicles-server
 * @package: com.zxtk.vehicles.model.dto
 * @className: ds
 * @author: liuyong
 * @description: ${description}
 * @date: 2025/8/19 17:34
 * @version: 1.0
 */
public class RootDTO implements Serializable {

    private String touser;

    private String toparty;

    private String totag;

    private String msgtype;

    private int agentid;

    private Text text;

    private int safe;

    private int enable_id_trans;

    private int enable_duplicate_check;

    private int duplicate_check_interval;

    private Map template_card;

    public String getToparty() {
        return toparty;
    }

    public void setToparty(String toparty) {
        this.toparty = toparty;
    }

    public String getTotag() {
        return totag;
    }

    public void setTotag(String totag) {
        this.totag = totag;
    }

    public String getMsgtype() {
        return msgtype;
    }

    public void setMsgtype(String msgtype) {
        this.msgtype = msgtype;
    }

    public int getAgentid() {
        return agentid;
    }

    public void setAgentid(int agentid) {
        this.agentid = agentid;
    }

    public Text getText() {
        return text;
    }

    public void setText(Text text) {
        this.text = text;
    }

    public int getSafe() {
        return safe;
    }

    public void setSafe(int safe) {
        this.safe = safe;
    }

    public int getEnable_id_trans() {
        return enable_id_trans;
    }

    public void setEnable_id_trans(int enable_id_trans) {
        this.enable_id_trans = enable_id_trans;
    }

    public int getEnable_duplicate_check() {
        return enable_duplicate_check;
    }

    public void setEnable_duplicate_check(int enable_duplicate_check) {
        this.enable_duplicate_check = enable_duplicate_check;
    }

    public int getDuplicate_check_interval() {
        return duplicate_check_interval;
    }

    public void setDuplicate_check_interval(int duplicate_check_interval) {
        this.duplicate_check_interval = duplicate_check_interval;
    }

    public String getTouser() {
        return touser;
    }

    public void setTouser(String touser) {
        this.touser = touser;
    }

    public Map getTemplate_card() {
        return template_card;
    }

    public void setTemplate_card(Map template_card) {
        this.template_card = template_card;
    }
}

