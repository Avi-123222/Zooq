package com.zooq.service;

import java.util.List;

import com.zooq.exception.ProductException;
import com.zooq.modal.Rating;
import com.zooq.modal.User;
import com.zooq.request.RatingRequest;

public interface RatingServices {
	
	public Rating createRating(RatingRequest req,User user) throws ProductException;
	
	public List<Rating> getProductsRating(Long productId);

}
