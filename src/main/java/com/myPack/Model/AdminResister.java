package com.myPack.Model;

public class AdminResister {

	private int admin_id;
	private String username;
	private String password;

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	private String email;
	private String status;

	public int getAdmin_id() {
		return admin_id;
	}

	public void setAdmin_id(int admin_id) {
		this.admin_id = admin_id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public AdminResister(int admin_id, String username, String email, String status) {
		super();
		this.admin_id = admin_id;
		this.username = username;
		this.email = email;
		this.status = status;
	}

	public AdminResister() {
		super();
		// TODO Auto-generated constructor stub
	}

	@Override
	public String toString() {
		return "AdminResister [admin_id=" + admin_id + ", username=" + username + ", email=" + email + ", status="
				+ status + "]";
	}

}
