<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List"%>
    <%@ page import="com.myPack.Model.DealerModel" %>
    <%
    List<DealerModel> dealerList = (List<DealerModel>) request.getAttribute("dealersField");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - Dealer Panel</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            min-height: 100vh;
            background: linear-gradient(135deg, #1e1e2f, #2c2c54, #1a1a40);
            background-attachment: fixed;
            color: #fff;
        }

      

        /* Main Content */
        .main-content {
            margin-left: 240px;
            padding: 30px;
            flex-grow: 1;
            animation: fadeIn 0.6s ease-in-out;
        }

        .main-content h1 {
            margin-bottom: 20px;
        }

        /* Orders Table */
        .orders-table {
            background: rgba(255, 255, 255, 0.05);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: #fff;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        th {
            background: rgba(255,255,255,0.08);
            font-size: 15px;
            text-transform: uppercase;
        }

        tr:hover {
            background: rgba(255, 255, 255, 0.1);
        }

        /* Status Badges */
        .status {
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: bold;
        }

        .pending { background: #e67e22; }
        .completed { background: #27ae60; }
        .processing { background: #2980b9; }
        .cancelled { background: #c0392b; }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<!-- Main Content -->
<div class="main-content" style="margin-left:50px;">
    <h1>📦 Dealer Request For Login</h1>

    <div class="orders-table">
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Company Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Password</th>
                    <th>Request Time</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
               <% if (dealerList != null) {
                    for (DealerModel d1 : dealerList) { %>
                <tr>
                    <td><%= d1.getDealerName() %></td>
                    <td><%= d1.getDealer_Company_Name() %></td>
                    <td><%= d1.getEmail() %></td>
                    <td><%= d1.getPhone() %></td>
                    <td><%= d1.getAddress() %></td>
                    <td><%= d1.getPassword() %></td>
                    <td><%= d1.getCreateDateTime() %></td>
                    <td>
                        <span class="status <%= 
                            d1.getStatus() != null ? 
                                (d1.getStatus().equalsIgnoreCase("Pending") ? "pending" : 
                                (d1.getStatus().equalsIgnoreCase("Approved") ? "completed" : "cancelled")) 
                                : "pending" 
                        %>">
                            <%= d1.getStatus() != null ? d1.getStatus() : "Pending" %>
                        </span>
                    </td>
                    <td>
                        <form action="UpdateDealerStatus" method="post">
                            <!-- Pass dealer's unique email -->
                            <input type="hidden" name="email" value="<%= d1.getEmail() %>" />

                            <select name="status"
                                style="padding:6px 12px; border-radius:8px; font-weight:bold; border:2px solid #ccc; cursor:pointer; background-color:#f0ad4e; color:white;"
                                onchange="this.style.backgroundColor=this.value==='Approved'?'#5cb85c':this.value==='Rejected'?'#d9534f':'#f0ad4e'; this.style.color='white'; this.form.submit();">

                                <option value="Pending" <%= "Pending".equalsIgnoreCase(d1.getStatus()) ? "selected" : "" %>>Pending</option>
                                <option value="Approved" <%= "Approved".equalsIgnoreCase(d1.getStatus()) ? "selected" : "" %>>Approved</option>
                                <option value="Rejected" <%= "Rejected".equalsIgnoreCase(d1.getStatus()) ? "selected" : "" %>>Reject</option>
                            </select>
                        </form>
                    </td>
                </tr>
               <%  } } %>
            </tbody>
        </table>
                        <a href="${pageContext.request.contextPath}/BackToAdminDashboard" 
   style="position:absolute;left:100px;margin-top:25px; padding:10px 20px; 
          background-color:#00CFFF; color:#1B1B2F; text-decoration:none; 
          border:none; border-radius:6px; cursor:pointer; font-size:16px; 
          font-weight:bold; display:inline-block;">
    ⬅ Back
</a>
    </div>
</div>

</body>
</html>
    