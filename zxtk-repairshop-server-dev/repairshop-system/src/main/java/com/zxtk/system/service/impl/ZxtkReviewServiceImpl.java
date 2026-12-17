package com.zxtk.system.service.impl;

import com.zxtk.common.exception.ServiceException;
import com.zxtk.system.domain.ZxtkReview;
import com.zxtk.system.domain.ZxtkWorkOrder;
import com.zxtk.system.mapper.ZxtkReviewMapper;
import com.zxtk.system.mapper.ZxtkWorkOrderMapper;
import com.zxtk.system.service.IZxtkReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class ZxtkReviewServiceImpl implements IZxtkReviewService {
    @Autowired private ZxtkReviewMapper mapper;
    @Autowired private ZxtkWorkOrderMapper workOrderMapper;

    @Override
    @Transactional
    public ZxtkReview create(ZxtkReview review, Long userId) {
        if (review == null || review.getWorkOrderId() == null) throw new ServiceException("缺少工单ID");
        if (review.getRating() == null || review.getRating() < 1 || review.getRating() > 5) {
            throw new ServiceException("评分必须为1到5分");
        }
        ZxtkWorkOrder order = workOrderMapper.selectById(review.getWorkOrderId());
        if (order == null || userId == null || !userId.equals(order.getUserId())) throw new ServiceException("无权评价该工单");
        if (!"4".equals(order.getRepairOrder())) throw new ServiceException("工单完成后才能评价");
        if (order.getRepairmanId() == null) throw new ServiceException("工单没有维修师傅");
        if (mapper.selectByWorkOrderId(review.getWorkOrderId()) != null) throw new ServiceException("该工单已经评价");
        review.setReviewId(null);
        review.setUserId(userId);
        review.setRepairmanId(order.getRepairmanId());
        review.setIsDelete(0);
        try {
            if (mapper.insert(review) != 1) throw new ServiceException("评价提交失败");
        } catch (DuplicateKeyException ex) {
            // zxtk_review.active_work_order_id 生成列 + 唯一索引保证每工单仅一条有效评价。
            // 并发双击/重放时由数据库约束兜底，转为与前置检查一致的业务错误（SY-04）。
            throw new ServiceException("该工单已经评价");
        }
        return mapper.selectById(review.getReviewId());
    }

    public ZxtkReview selectById(Long id) {
        ZxtkReview review = mapper.selectById(id);
        if (review == null) throw new ServiceException("评价不存在");
        return review;
    }
    public List<ZxtkReview> selectList(ZxtkReview query) { return mapper.selectList(query); }
    public int delete(Long id) { return mapper.deleteById(id); }
}
