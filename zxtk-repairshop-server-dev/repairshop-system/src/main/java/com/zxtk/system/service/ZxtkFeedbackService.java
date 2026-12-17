package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkFeedback;

import java.util.List;

public interface ZxtkFeedbackService {
    int insert(ZxtkFeedback feedback);
    List<ZxtkFeedback> selectAll(ZxtkFeedback feedback);
}
