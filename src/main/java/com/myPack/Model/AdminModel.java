package com.myPack.Model;

import java.time.LocalDateTime;

public class AdminModel {

	private int admin_id;
	private String usernameStrin;
	private String email;
	private String password_hash;
	private String name;
	private LocalDateTime created_at;

	public int getAdmin_id() {
		return admin_id;
	}

	public void setAdmin_id(int admin_id) {
		this.admin_id = admin_id;
	}

	public String getUsernameStrin() {
		return usernameStrin;
	}

	public void setUsernameStrin(String usernameStrin) {
		this.usernameStrin = usernameStrin;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword_hash() {
		return password_hash;
	}

	public void setPassword_hash(String password_hash) {
		this.password_hash = password_hash;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public LocalDateTime getCreated_at() {
		return created_at;
	}

	public void setCreated_at(LocalDateTime created_at) {
		this.created_at = created_at;
	}

	public AdminModel(int admin_id, String usernameStrin, String email, String password_hash, String name,
			LocalDateTime created_at) {
		super();
		this.admin_id = admin_id;
		this.usernameStrin = usernameStrin;
		this.email = email;
		this.password_hash = password_hash;
		this.name = name;
		this.created_at = created_at;
	}

	public AdminModel() {
		super();
		// TODO Auto-generated constructor stub
	}

	@Override
	public String toString() {
		return "AdminModel [admin_id=" + admin_id + ", usernameStrin=" + usernameStrin + ", email=" + email
				+ ", password_hash=" + password_hash + ", name=" + name + ", created_at=" + created_at + "]";
	}

}
