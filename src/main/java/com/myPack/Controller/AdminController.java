package com.myPack.Controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.myPack.Dao.Product_Order;
import com.myPack.Dao.ResisterAdmin;
import com.myPack.Dao.ResisterDealerDao;
import com.myPack.Model.AdminResister;
import com.myPack.Model.DealerModel;
import com.myPack.Model.My_Product_Order;

@WebServlet({ "/RegisterServlet", "/Managedealers", "/UpdateDealerStatus", "/UpdateOrderServletByAdmin",
		"/requestAcceptByAdmin", "/SeeDealerOredrs", "/MyregisterAdmins", "/Adminmanage", "/UpdateAdminStatus" })
public class AdminController extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String mychoose = request.getServletPath();
		if (mychoose.equals("/RegisterServlet")) {
			RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp");
			rd.forward(request, response);

		} else if (mychoose.equals("/Managedealers")) {
			ResisterDealerDao resisterDealerDao = new ResisterDealerDao();
			List<DealerModel> dealerFetchList = resisterDealerDao.fetchAllDealers();
			request.setAttribute("dealersField", dealerFetchList);

			request.getRequestDispatcher("/WEB-INF/AdminPages/Managedealers.jsp").forward(request, response);
		}

		else if (mychoose.equals("/requestAcceptByAdmin")) {
			Product_Order productOrder = new Product_Order();
			List<My_Product_Order> dealerOrders = productOrder.showDealerOrderstoAdmin();
			request.setAttribute("dealersField1", dealerOrders);
			request.getRequestDispatcher("/WEB-INF/AdminPages/AcceptDealersOrder.jsp").forward(request, response);
		} else if (mychoose.equals("/SeeDealerOredrs")) {
			Product_Order productOrder = new Product_Order();
			HttpSession session = request.getSession(false);
			String dealerName = (String) session.getAttribute("username");
			List<My_Product_Order> dealerOrders = productOrder.showDealerOrders(dealerName);
			request.setAttribute("dealersField2", dealerOrders);
			request.getRequestDispatcher("/WEB-INF/Dealers/ViewOrdersDealer.jsp").forward(request, response);
		} else if (mychoose.equals("/Adminmanage")) {
			ResisterAdmin dao = new ResisterAdmin();
			List<AdminResister> adminList = dao.fetchAllAdmins();
			request.setAttribute("adminList", adminList);
			request.getRequestDispatcher("/WEB-INF/AdminPages/Adminmanage.jsp").forward(request, response);
		}

	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String choose = request.getServletPath();

		if (choose.equals("/RegisterServlet")) {

			String uname = request.getParameter("username");
			String pass = request.getParameter("mypassword");
			String role = request.getParameter("rolee");

			Connection con = null;
			PreparedStatement pstmt = null;
			ResultSet rs = null;

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				con = DriverManager.getConnection("jdbc:mysql://localhost:3306/BreadManagementSystem", "root",
						"Omkar@1234");
				System.out.println("connected successfully");

				pstmt = con.prepareStatement(
						"select username,password_hash from admins where username = ? and password_hash = ?");
				pstmt.setString(1, uname);
				pstmt.setString(2, pass);
				rs = pstmt.executeQuery();

				if ("admin".equalsIgnoreCase(role)) {

					System.out.println("request add into admin. role=" + role);

					if (rs.next()) {
						request.getRequestDispatcher("/WEB-INF/AdminPages/AdminDashBoard.jsp").forward(request,
								response);
					} else {
						{
							request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request,
									response);
						}
					}

				}

				else if ("AddAdmin".equalsIgnoreCase(role)) {
					System.out.println("request add into Addadmin. role=" + role);
					PreparedStatement pttt = con
							.prepareStatement("select status from AdditionalAdmin where username=? and password=? ");
					pttt.setString(1, uname);
					pttt.setString(2, pass);

					ResultSet rssResultSet = pttt.executeQuery();
					if (rssResultSet.next()) {
						String statuscheck = rssResultSet.getString("status");
						if (statuscheck.equalsIgnoreCase("Approved")) {
							RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/AdminPages/AddAdmin.jsp");
							rd.forward(request, response);
						} else {
							request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request,
									response);
						}
					} else {
						request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request, response);
					}
				}

				else if ("dealer".equalsIgnoreCase(role)) {
					System.out.println("request add into admin. role=" + role);

					PreparedStatement pstmt1 = con.prepareStatement(
							" select status from dealers where  DealerName = ? and password_hash =? ");

					pstmt1.setString(1, uname);
					pstmt1.setString(2, pass);

					ResultSet rs1 = pstmt1.executeQuery();
					if (rs1.next()) {
						String verify = rs1.getString("status");
						if (verify.equalsIgnoreCase("Approved")) {
							// for identify the perticylar user.
							HttpSession session = request.getSession();
							session.setAttribute("username", uname);

							RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/Dealers/DealerdashBoard.jsp");
							rd.forward(request, response);
						} else {
							request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request,
									response);
						}
					} else {
						request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request, response);
					}

				}

			} catch (Exception e) {
				e.printStackTrace();
				request.setAttribute("errorMessage", "Something went wrong. Please try again.");
				request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp").forward(request, response);

			} finally {
				try {
					if (rs != null)
						rs.close();
				} catch (Exception ignore) {
				}
				try {
					if (pstmt != null)
						pstmt.close();
				} catch (Exception ignore) {
				}
				try {
					if (con != null)
						con.close();
				} catch (Exception ignore) {
				}
			}
		} else if (choose.equals("/UpdateDealerStatus"))

		{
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
				response.sendRedirect("Managedealers");
			} else if (status.equalsIgnoreCase("Rejected")) {
				ResisterDealerDao daoo = new ResisterDealerDao();
				boolean y = daoo.DeleteDealers(email);
				if (y) {
					System.out.println("deleted successfully");
				} else {
					System.out.println("deletion block is not working .");
				}

				response.sendRedirect("Managedealers");

			}

		}

		else if (choose.equals("/UpdateAdminStatus")) {
			String email = request.getParameter("email");
			String status = request.getParameter("status");
			if (status.equalsIgnoreCase("Approved")) {
				ResisterAdmin dao = new ResisterAdmin();
				boolean updated = dao.UpdateAdminList(email, status);

				if (updated) {
					System.out.println(email + status);
				} else {
					System.out.println(email + status);
				}
				List<AdminResister> adminList = dao.fetchAllAdmins();
				request.setAttribute("adminList", adminList);

				response.sendRedirect("Adminmanage");

			} else if (status.equalsIgnoreCase("Rejected")) {
				ResisterAdmin dao = new ResisterAdmin();
				boolean y = dao.DeleteAdmins(email);
				if (y) {
					System.out.println("deleted successfully");
				} else {
					System.out.println("deletion block is not working .");
				}

				response.sendRedirect("Adminmanage");

			}

		}

		else if (choose.equals("/UpdateOrderServletByAdmin")) {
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
			response.sendRedirect("requestAcceptByAdmin");

		}

		else if (choose.equals("/MyregisterAdmins")) {
			String uname = request.getParameter("username");
			String email = request.getParameter("email");
			String password = request.getParameter("password");

			AdminResister adminResister1 = new AdminResister();
			adminResister1.setUsername(uname);
			adminResister1.setEmail(email);
			adminResister1.setPassword(password);

			ResisterAdmin admin = new ResisterAdmin();
			admin.saveAdminResister(adminResister1);

			RequestDispatcher rdd = request.getRequestDispatcher("/WEB-INF/AdminPages/dashBoard.jsp");
			rdd.forward(request, response);
		}
	}
}
