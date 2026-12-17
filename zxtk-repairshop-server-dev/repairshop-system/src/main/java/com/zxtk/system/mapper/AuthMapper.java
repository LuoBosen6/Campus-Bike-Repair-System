package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkUsers;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AuthMapper {
    Boolean register(ZxtkUsers zxtkUsers);
    int countByPhone(String phone);
}
