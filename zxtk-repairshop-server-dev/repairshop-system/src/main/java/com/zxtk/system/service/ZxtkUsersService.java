package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkUsers;

import java.util.List;

public interface ZxtkUsersService {
    Boolean insert(ZxtkUsers zxtkUsers);
    ZxtkUsers selectUserByPhone(String phone);
    ZxtkUsers selectUserById(Long id);
    List<ZxtkUsers> selectUserList(ZxtkUsers zxtkUsers);
}
