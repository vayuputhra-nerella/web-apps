package com.model;

public class UserLogin {

	private String email;
	private String password;

	public UserLogin() {

	}

	public UserLogin(String em, String pwd) {
		this.email = em;
		this.password = pwd;

	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
}
