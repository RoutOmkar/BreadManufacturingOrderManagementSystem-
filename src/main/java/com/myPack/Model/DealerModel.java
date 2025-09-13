package com.myPack.Model;

import java.time.LocalDateTime;

public class DealerModel {

	private int id;

	@Override
	public String toString() {
		return "DealerModel [id=" + id + ", DealerName=" + DealerName + ", dealer_Company_Name=" + dealer_Company_Name
				+ ", email=" + email + ", phone=" + phone + ", address=" + address + ", status=" + status
				+ ", password=" + password + ", createDateTime=" + createDateTime + "]";
	}

	public DealerModel() {
		super();
		// TODO Auto-generated constructor stub
	}

	public DealerModel(int id, String dealerName, String dealer_Company_Name, String email, String phone,
			String address, String status, String password, LocalDateTime createDateTime) {
		super();
		this.id = id;
		DealerName = dealerName;
		this.dealer_Company_Name = dealer_Company_Name;
		this.email = email;
		this.phone = phone;
		this.address = address;
		this.status = status;
		this.password = password;
		this.createDateTime = createDateTime;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getDealerName() {
		return DealerName;
	}

	public void setDealerName(String dealerName) {
		DealerName = dealerName;
	}

	public String getDealer_Company_Name() {
		return dealer_Company_Name;
	}

	public void setDealer_Company_Name(String dealer_Company_Name) {
		this.dealer_Company_Name = dealer_Company_Name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public LocalDateTime getCreateDateTime() {
		return createDateTime;
	}

	public void setCreateDateTime(LocalDateTime createDateTime) {
		this.createDateTime = createDateTime;
	}

	private String DealerName;
	private String dealer_Company_Name;
	private String email;
	private String phone;
	private String address;
	private String status;
	private String password;
	private LocalDateTime createDateTime;

}
