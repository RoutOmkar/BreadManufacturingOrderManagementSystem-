package com.myPack.Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({ "/myaddDealers", "/BackToLoginPage", "/BackToDealerDashBoard", "/tracorder", "/BackToAdminDashboard",
		"/production" })
public class ExtraFeaturesAdminToDealer extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String choose = request.getServletPath();
		if (choose.equals("/myaddDealers")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/AdminPages/addDealers.jsp");
			rd.forward(request, response);
		} else if (choose.equals("/BackToLoginPage")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp");
			rd.forward(request, response);
		} else if (choose.equals("/BackToDealerDashBoard")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/Dealers/DealerdashBoard.jsp");
			rd.forward(request, response);
		} else if (choose.equals("/tracorder")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/Dealers/trackOrder.jsp");
			rd.forward(request, response);
		} else if (choose.equals("/BackToAdminDashboard")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/AdminPages/AdminDashBoard.jsp");
			rd.forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}

}
