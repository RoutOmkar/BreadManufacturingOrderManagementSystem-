package com.myPack.Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.myPack.Dao.Product_Order;
import com.myPack.Dao.ResisterDealerDao;
import com.myPack.Model.DealerModel;
import com.myPack.Model.My_Product_Order;

@WebServlet({ "/DealerResister", "/MyRegisterServlet", "/save_order" })
public class DealerController extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/Dealers/DealerResister.jsp");
		rd.forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String path = request.getServletPath();

		if (path.equals("/MyRegisterServlet")) {
			String name = request.getParameter("dealerName");
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			String companyName = request.getParameter("companyName");
			String phone = request.getParameter("phone");
			String address = request.getParameter("address");

			DealerModel dealerModel = new DealerModel();
			dealerModel.setDealerName(name);
			dealerModel.setEmail(email);
			dealerModel.setPassword(password);
			dealerModel.setDealer_Company_Name(companyName);
			dealerModel.setPhone(phone);
			dealerModel.setAddress(address);

			ResisterDealerDao rd = new ResisterDealerDao();
			int result = rd.addDealer(dealerModel);

			RequestDispatcher rdd = request.getRequestDispatcher("/WEB-INF/Success/success.jsp");
			rdd.forward(request, response);

		} else if (path.equals("/save_order")) {
			String orderdate = request.getParameter("orderDate");
			String deliverydate = request.getParameter("deliveryDate");
			String productid = request.getParameter("productId");
			String quantity = request.getParameter("quantity");
			String unitprice = request.getParameter("unitPrice");
			String totalamount = request.getParameter("totalAmount");
			String deliveryaddress = request.getParameter("deliveryAddress");
			String instructions = request.getParameter("instructions");
			String productname = request.getParameter("productName");
			String dealername = request.getParameter("dealername");

			My_Product_Order my_Product_Order = new My_Product_Order();
			my_Product_Order.setOrder_date(orderdate);
			my_Product_Order.setDelivery_date(deliverydate);
			my_Product_Order.setProduct_id(Integer.parseInt(productid));
			my_Product_Order.setQuantity(Integer.parseInt(quantity));
			my_Product_Order.setUnit_price(Double.parseDouble(unitprice));
			my_Product_Order.setTotal_amount(Double.parseDouble(totalamount));
			my_Product_Order.setDelivery_address(deliveryaddress);
			my_Product_Order.setSpecial_instructions(instructions);
			my_Product_Order.setProduct_name(productname);
			my_Product_Order.setDealerName(dealername);

			Product_Order dao = new Product_Order();
			dao.addDealerorders(my_Product_Order);

			RequestDispatcher rdd = request.getRequestDispatcher("/WEB-INF/Dealers/RequestDealingOrders.jsp");
			rdd.forward(request, response);

		}

	}
}
