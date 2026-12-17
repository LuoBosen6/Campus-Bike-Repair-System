package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkUsers;

import java.util.List;

public interface ZxtkUsersMapper {
    int insert (ZxtkUsers zxtkUsers);
    ZxtkUsers selectByPhone(String phone);
    ZxtkUsers selectById(Long id);
    List<ZxtkUsers> selectAll(ZxtkUsers zxtkUsers);
}
