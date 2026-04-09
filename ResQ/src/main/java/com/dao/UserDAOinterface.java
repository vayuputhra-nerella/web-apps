package com.dao;

import com.model.User;
import com.model.UserLogin;

public interface UserDAOinterface {

	public String registerUser(User user);

	public User selectUserByEmail(UserLogin ul);

//    List<User> getPendingUsers();

//    boolean approveUser(int id);
}