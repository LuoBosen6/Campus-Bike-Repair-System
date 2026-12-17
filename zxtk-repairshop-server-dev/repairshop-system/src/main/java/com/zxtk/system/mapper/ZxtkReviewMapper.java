package com.zxtk.system.mapper;

import com.zxtk.system.domain.ZxtkReview;
import java.util.List;

public interface ZxtkReviewMapper {
    ZxtkReview selectById(Long reviewId);
    ZxtkReview selectByWorkOrderId(Long workOrderId);
    List<ZxtkReview> selectList(ZxtkReview query);
    int insert(ZxtkReview review);
    int deleteById(Long reviewId);
}
