package com.zxtk.system.service.impl;

import com.zxtk.system.domain.ZxtkFeedback;
import com.zxtk.system.mapper.ZxtkFeedbackMapper;
import com.zxtk.system.service.ZxtkFeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ZxtkFeedbackServiceImpl implements ZxtkFeedbackService {

    @Autowired
    private ZxtkFeedbackMapper zxtkFeedbackMapper;
    @Override
    public int insert(ZxtkFeedback feedback) {
        return zxtkFeedbackMapper.insert(feedback);
    }
    @Override
    public List<ZxtkFeedback> selectAll(ZxtkFeedback feedback) {
        return zxtkFeedbackMapper.selectAll(feedback);
    }
}
