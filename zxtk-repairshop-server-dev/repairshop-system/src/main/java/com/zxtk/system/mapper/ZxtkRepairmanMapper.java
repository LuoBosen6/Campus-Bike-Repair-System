package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkRepairman;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface ZxtkRepairmanMapper {
//   分页获取维修人员列表
    List<ZxtkRepairman> findAll(ZxtkRepairman zxtkRepairman);
    //添加维修人员列表
    int insertRepairman(ZxtkRepairman zxtkRepairman);
    int updateRepairman(ZxtkRepairman zxtkRepairman);
    int deleteById(Long id);
    ZxtkRepairman selectByPhone(String phone);
    ZxtkRepairman selectById(Long id);
}
