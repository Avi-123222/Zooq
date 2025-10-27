package com.zooq.service;

import java.util.List;

import com.zooq.exception.UserException;
import com.zooq.modal.User;

public interface UserService {
	
	public User findUserById(Long userId) throws UserException;
	
	public User findUserProfileByJwt(String jwt) throws UserException;
	
	public List<User> findAllUsers();

}
