<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.myPack.Model.My_Product_Order" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dealer Orders</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #2b2b4f;
        color: #fff;
        margin: 0;
        padding: 15px;
    }
    h1 { margin-bottom: 15px; font-size: 22px; }
    table { width: 100%; border-collapse: collapse; font-size: 13px; }
    th, td {
        padding: 6px 8px;
        text-align: left;
        border-bottom: 1px solid #555;
        white-space: nowrap;
    }
    th { background-color: #3b3b5e; position: sticky; top: 0; z-index: 2; }
    tr:nth-child(even) { background-color: #3f3f6a; }
    tr:nth-child(odd) { background-color: #2f2f53; }
    .status-label {
        padding: 3px 6px;
        border-radius: 4px;
        font-size: 11px;
        font-weight: bold;
        text-align: center;
        display: inline-block;
    }
    .status-pending { background-color: #ffc107; color: black; }
    .status-accepted { background-color: #28a745; color: white; }
    .status-inproduction { background-color: #17a2b8; color: white; }
    .status-shipped { background-color: #007bff; color: white; }
    .status-delivered { background-color: #20c997; color: white; }
    .status-rejected { background-color: #dc3545; color: white; }
    .status-cancelled { background-color: #6c757d; color: white; }

    select.action-dropdown {
        padding: 3px;
        font-size: 12px;
        border-radius: 4px;
        cursor: pointer;
        border: 1px solid #f0ad4e;
        background-color: #f0ad4e;
        color: white;
    }
    .submit-btn {
        margin-top: 12px;
        padding: 8px 16px;
        font-size: 14px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        background-color: #28a745;
        color: #fff;
        font-weight: bold;
    }
    .submit-btn:hover { background-color: #218838; }

    .back-btn {
        position:absolute;
        left:12px;
        margin-top:25px;
        padding:10px 20px;
        background-color:#00CFFF;
        color:#1B1B2F;
        text-decoration:none;
        border:none;
        border-radius:6px;
        cursor:pointer;
        font-size:16px;
        font-weight:bold;
        display:inline-block;
    }
</style>
</head>
<body>

<div class="main-content">
    <h1>📦 Dealer Orders</h1>

    <div class="orders-table">
        <table border="1" cellspacing="0" cellpadding="8">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Order Date</th>
                    <th>Delivery Date</th>
                    <th>Product ID</th>
                    <th>Product Name</th>
                    <th>Qty</th>
                    <th>Unit Price</th>
                    <th>Total</th>
                    <th>Address</th>
                    <th>Instructions</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<My_Product_Order> dealerOrders = (List<My_Product_Order>) request.getAttribute("dealersField5");
                if (dealerOrders != null && !dealerOrders.isEmpty()) {
                    for (My_Product_Order order : dealerOrders) {
            %>
                <tr>
                    <td><%= order.getOrder_id() %></td>
                    <td><%= order.getOrder_date() %></td>
                    <td><%= order.getDelivery_date() %></td>
                    <td><%= order.getProduct_id() %></td>
                    <td><%= order.getProduct_name() %></td>
                    <td><%= order.getQuantity() %></td>
                    <td><%= order.getUnit_price() %></td>
                    <td><%= order.getTotal_amount() %></td>
                    <td><%= order.getDelivery_address() %></td>
                    <td><%= order.getSpecial_instructions() %></td>
                    <td>
                        <span class="status-label status-<%= 
                            order.getStatus() != null ? order.getStatus().toLowerCase() : "pending"
                        %>">
                            <%= order.getStatus() != null ? order.getStatus() : "Pending" %>
                        </span>
                    </td>
                    <td>
                        <!-- ✅ Individual form for each row -->
                        <form action="UpdateOrderServletByAddAdmin" method="post">
                            <input type="hidden" name="product_id" value="<%= order.getProduct_id() %>" />
                            <input type="hidden" name="order_id" value="<%= order.getOrder_id() %>" />

                            <select name="status" onchange="this.form.submit()" class="action-dropdown">
                                <option value="Pending" <%= "Pending".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Pending</option>
                                <option value="Accepted" <%= "Accepted".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Accepted</option>
                                <option value="InProduction" <%= "InProduction".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>In Production</option>
                                <option value="Shipped" <%= "Shipped".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Shipped</option>
                                <option value="Delivered" <%= "Delivered".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Delivered</option>
                                <option value="Rejected" <%= "Rejected".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Rejected</option>
                                <option value="Cancelled" <%= "Cancelled".equalsIgnoreCase(order.getStatus()) ? "selected" : "" %>>Cancelled</option>
                            </select>
                        </form>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="12" style="text-align:center; color: #ccc;">No Dealer Orders Found</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <!-- Back button -->
        <a href="${pageContext.request.contextPath}/BackToExtraAdminDashboard" class="back-btn">⬅ Back</a>
    </div>
</div>

</body>
</html>
