package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkRepairman;
import java.util.List;


public interface ZxtkRepairmanService {
     List<ZxtkRepairman> findAllData(ZxtkRepairman zxtkRepairman);
    int insert(ZxtkRepairman zxtkRepairman);
    int update (ZxtkRepairman zxtkRepairman);
    int delete (Long id);
    ZxtkRepairman selectByPhone(String phone);
    ZxtkRepairman selectById(Long id);
}
