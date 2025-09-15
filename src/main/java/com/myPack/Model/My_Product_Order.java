package com.myPack.Model;

public class My_Product_Order {
	private String dealerName;

	public String getDealerName() {
		return dealerName;
	}

	public void setDealerName(String dealerName) {
		this.dealerName = dealerName;
	}

	private int order_id;
	private String order_date;
	private String delivery_date;
	private int product_id;
	private String product_name;
	private int quantity;
	private double unit_price;
	private double total_amount;
	private String delivery_address;
	private String special_instructions;
	private String status;

	@Override
	public String toString() {
		return "My_Product_Order [order_id=" + order_id + ", order_date=" + order_date + ", delivery_date="
				+ delivery_date + ", product_id=" + product_id + ", product_name=" + product_name + ", quantity="
				+ quantity + ", unit_price=" + unit_price + ", total_amount=" + total_amount + ", delivery_address="
				+ delivery_address + ", special_instructions=" + special_instructions + ", status=" + status + "]";
	}

	public My_Product_Order() {
		super();
		// TODO Auto-generated constructor stub
	}

	public My_Product_Order(int order_id, String order_date, String delivery_date, int product_id, String product_name,
			int quantity, double unit_price, double total_amount, String delivery_address, String special_instructions,
			String status) {
		super();
		this.order_id = order_id;
		this.order_date = order_date;
		this.delivery_date = delivery_date;
		this.product_id = product_id;
		this.product_name = product_name;
		this.quantity = quantity;
		this.unit_price = unit_price;
		this.total_amount = total_amount;
		this.delivery_address = delivery_address;
		this.special_instructions = special_instructions;
		this.status = status;
	}

	public int getOrder_id() {
		return order_id;
	}

	public void setOrder_id(int order_id) {
		this.order_id = order_id;
	}

	public String getOrder_date() {
		return order_date;
	}

	public void setOrder_date(String order_date) {
		this.order_date = order_date;
	}

	public String getDelivery_date() {
		return delivery_date;
	}

	public void setDelivery_date(String delivery_date) {
		this.delivery_date = delivery_date;
	}

	public int getProduct_id() {
		return product_id;
	}

	public void setProduct_id(int product_id) {
		this.product_id = product_id;
	}

	public String getProduct_name() {
		return product_name;
	}

	public void setProduct_name(String product_name) {
		this.product_name = product_name;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getUnit_price() {
		return unit_price;
	}

	public void setUnit_price(double unit_price) {
		this.unit_price = unit_price;
	}

	public double getTotal_amount() {
		return total_amount;
	}

	public void setTotal_amount(double total_amount) {
		this.total_amount = total_amount;
	}

	public String getDelivery_address() {
		return delivery_address;
	}

	public void setDelivery_address(String delivery_address) {
		this.delivery_address = delivery_address;
	}

	public String getSpecial_instructions() {
		return special_instructions;
	}

	public void setSpecial_instructions(String special_instructions) {
		this.special_instructions = special_instructions;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

}
