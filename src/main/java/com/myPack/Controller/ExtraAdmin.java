package com.myPack.Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.myPack.Dao.Product_Order;
import com.myPack.Dao.ResisterDealerDao;
import com.myPack.Model.DealerModel;
import com.myPack.Model.My_Product_Order;

@WebServlet({ "/requestAcceptByAddAdminProd", "/BackToExtraAdminDashboard", "/UpdateOrderServletByAddAdmin",
		"/UpdateDealerStatusInAddAdmin", "/ManagedealersByExtraAdmins" })
public class ExtraAdmin extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String chooseString = request.getServletPath();
		if (chooseString.equals("/requestAcceptByAddAdminProd")) {
			Product_Order productOrder = new Product_Order();
			List<My_Product_Order> dealerOrders = productOrder.showDealerOrderstoAdmin();
			request.setAttribute("dealersField5", dealerOrders);
			request.getRequestDispatcher("/WEB-INF/AdminPages/ExtraAdminProd.jsp").forward(request, response);
		} else if (chooseString.equals("/BackToExtraAdminDashboard")) {
			request.getRequestDispatcher("/WEB-INF/AdminPages/AddAdmin.jsp").forward(request, response);

		} else if (chooseString.equals("/ManagedealersByExtraAdmins")) {
			ResisterDealerDao resisterDealerDao = new ResisterDealerDao();
			List<DealerModel> MydealerFetchList = resisterDealerDao.fetchAllDealers();
			request.setAttribute("dealersField5", MydealerFetchList);

			request.getRequestDispatcher("/WEB-INF/AdminPages/DealerManagingByExtraAdmin.jsp").forward(request,
					response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String choose = request.getServletPath();
		if (choose.equals("/UpdateOrderServletByAddAdmin")) {

			int pid = Integer.parseInt(request.getParameter("product_id"));
			/* int oid = Integer.parseInt(request.getParameter("order_id")); */
			String status = request.getParameter("status");

			if (status.equalsIgnoreCase("Accepted")) {
				Product_Order product_Order = new Product_Order();
				boolean checking = product_Order.acceptDealerDealingStatus(pid, status);
				if (checking) {
					System.out.println("accepted successfully");
				} else {
					System.out.println("not accepted.");
				}

			} else if (status.equalsIgnoreCase("Rejected")) {
				int oid = Integer.parseInt(request.getParameter("order_id"));
				Product_Order product_Order = new Product_Order();
				boolean checking1 = product_Order.deleteWholeRequest(oid);
				System.out.println("Product ID received = " + oid);
				System.out.println("Status received = " + status);
				if (checking1) {
					System.out.println("rejected successfully");
				} else {
					System.out.println("not rejected.");
				}

			}
			response.sendRedirect("requestAcceptByAddAdminProd");

		} else if (choose.equals("/UpdateDealerStatusInAddAdmin")) {
			String email = request.getParameter("email");
			String status = request.getParameter("status");

			if (status.equalsIgnoreCase("Approved")) {
				ResisterDealerDao dao = new ResisterDealerDao();
				boolean updated = dao.UpdateDealerList(email, status);

				if (updated) {
					System.out.println(email + status);
				} else {
					System.out.println(email + status);
				}
				response.sendRedirect("ManagedealersByExtraAdmins");
			} else if (status.equalsIgnoreCase("Rejected")) {
				ResisterDealerDao daoo = new ResisterDealerDao();
				boolean y = daoo.DeleteDealers(email);
				if (y) {
					System.out.println("deleted successfully");
				} else {
					System.out.println("deletion block is not working .");
				}

				response.sendRedirect("ManagedealersByExtraAdmins");

			}

		}

	}

}
