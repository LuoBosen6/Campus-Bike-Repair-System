package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkFeedback;

import java.util.List;

public interface ZxtkFeedbackMapper {
    int insert(ZxtkFeedback record);
    List<ZxtkFeedback> selectAll(ZxtkFeedback feedback);
}
