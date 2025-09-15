package com.myPack.Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({ "", "/", "/ViewController", "/mygetstarted", "/DealerOredrs", "/ResisterAdminsPage" })
public class ViewController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String choose = request.getServletPath();
		System.out.println("Servlet path: " + choose);

		if (choose.equals("/ViewController") || choose.equals("") || choose.equals("/")) {
			// Landing page
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/LandingPage/landing.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/mygetstarted")) {
			// Admin dashboard
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/DealerOredrs")) {
			// Dealer orders page
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/Dealers/RequestDealingOrders.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/SeeDealerOredrs")) {
			// View dealer orders
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/Dealers/ViewOrdersDealer.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/ResisterAdminsPage")) {
			// View dealer orders
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/AdminPages/AdminresisterPage.jsp");
			rqd.forward(request, response);
		}

		else {
			// Fallback for unknown paths
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Page not found!");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
