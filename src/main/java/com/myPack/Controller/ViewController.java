package com.myPack.Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({ "", "/", "/ViewController", "/mygetstarted", "/DealerOredrs", "/SeeDealerOredrs" })
public class ViewController extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String choose = request.getServletPath();
		if (choose.equals("/ViewController")) {
			System.out.println("this is my landing page");
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/LandingPage/landing.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/mygetstarted")) {
			System.out.println(choose);
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp");
			rqd.forward(request, response);
		} else if (choose.equals("/DealerOredrs")) {
			System.out.println(choose);
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/Dealers/RequestDealingOrders.jsp");
			rqd.forward(request, response);
		} /*
			 * else if (choose.equals("/requestAcceptByAdmin")) {
			 * System.out.println(choose); RequestDispatcher rqd =
			 * request.getRequestDispatcher("/WEB-INF/AdminPages/AcceptDealersOrder.jsp");
			 * rqd.forward(request, response); }
			 */
		else if (choose.equals("/SeeDealerOredrs")) {
			System.out.println(choose);
			RequestDispatcher rqd = request.getRequestDispatcher("/WEB-INF/Dealers/ViewOrdersDealer.jsp");
			rqd.forward(request, response);
		}

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}

}
