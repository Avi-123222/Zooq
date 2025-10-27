package com.zooq.service;

import java.util.List;

import com.zooq.exception.ProductException;
import com.zooq.modal.Review;
import com.zooq.modal.User;
import com.zooq.request.ReviewRequest;

public interface ReviewService {

	public Review createReview(ReviewRequest req,User user) throws ProductException;
	
	public List<Review> getAllReview(Long productId);
	
	
}
