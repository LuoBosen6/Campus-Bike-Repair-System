package com.zxtk.system.service;

import com.zxtk.system.domain.ZxtkReview;
import java.util.List;

public interface IZxtkReviewService {
    ZxtkReview create(ZxtkReview review, Long userId);
    ZxtkReview selectById(Long id);
    List<ZxtkReview> selectList(ZxtkReview query);
    int delete(Long id);
}
