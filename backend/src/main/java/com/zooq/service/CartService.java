package com.zooq.service;

import com.zooq.exception.ProductException;
import com.zooq.modal.Cart;
import com.zooq.modal.CartItem;
import com.zooq.modal.User;
import com.zooq.request.AddItemRequest;

public interface CartService {
	
	public Cart createCart(User user);
	
	public CartItem addCartItem(Long userId,AddItemRequest req) throws ProductException;
	
	public Cart findUserCart(Long userId);

}
