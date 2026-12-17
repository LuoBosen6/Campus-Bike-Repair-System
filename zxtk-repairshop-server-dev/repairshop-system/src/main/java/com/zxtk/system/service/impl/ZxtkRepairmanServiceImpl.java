package com.zxtk.system.service.impl;

import com.zxtk.common.utils.SnowflakeIdUtil;
import com.zxtk.system.domain.ZxtkRepairman;
import com.zxtk.system.mapper.ZxtkRepairmanMapper;
import com.zxtk.system.service.ZxtkRepairmanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Random;

@Service
public class ZxtkRepairmanServiceImpl implements ZxtkRepairmanService {
    @Autowired
    private ZxtkRepairmanMapper zxtkRepairmanMapper;


    public List<ZxtkRepairman> findAllData(ZxtkRepairman zxtkRepairman){
        return zxtkRepairmanMapper.findAll(zxtkRepairman);
    }
    public int insert(ZxtkRepairman zxtkRepairman){
        Random random = new Random();
        // 使用雪花ID，全局唯一
        long snowId = SnowflakeIdUtil.genId();
        // 取后10位，前面补零
        String account = "RS" + String.format("%010d", snowId % 10000000000L);
        zxtkRepairman.setAccount(account);
        return zxtkRepairmanMapper.insertRepairman(zxtkRepairman);
    }
    public int update(ZxtkRepairman zxtkRepairman){
        return  zxtkRepairmanMapper.updateRepairman(zxtkRepairman);
    }
    public int delete(Long id){
        return zxtkRepairmanMapper.deleteById(id);
    }
    public ZxtkRepairman selectByPhone(String phone){
        return zxtkRepairmanMapper.selectByPhone(phone);
    }
    public ZxtkRepairman selectById(Long id){
        return zxtkRepairmanMapper.selectById(id);
    }
}
