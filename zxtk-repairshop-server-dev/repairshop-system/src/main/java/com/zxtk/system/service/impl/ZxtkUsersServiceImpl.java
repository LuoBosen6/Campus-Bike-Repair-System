package com.zxtk.system.service.impl;

import com.zxtk.system.domain.ZxtkUsers;
import com.zxtk.system.mapper.AuthMapper;
import com.zxtk.system.mapper.ZxtkUsersMapper;
import com.zxtk.system.service.ZxtkUsersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ZxtkUsersServiceImpl  implements ZxtkUsersService {
    @Autowired
    private ZxtkUsersMapper zxtkUsersMapper;

    @Override
    public Boolean insert(ZxtkUsers zxtkUsers) {
        int rows = zxtkUsersMapper.insert(zxtkUsers);
        return rows > 0;
    }
    @Override
    public ZxtkUsers selectUserByPhone(String phone){

        return zxtkUsersMapper.selectByPhone(phone);
    }

    @Override
    public ZxtkUsers selectUserById(Long id) {
        return zxtkUsersMapper.selectById(id);
    }

    @Override
    public List<ZxtkUsers> selectUserList(ZxtkUsers zxtkUsers) {
        return zxtkUsersMapper.selectAll(zxtkUsers);
    }
}
