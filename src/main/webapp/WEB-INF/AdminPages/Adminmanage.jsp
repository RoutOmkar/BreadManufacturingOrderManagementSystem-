<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.myPack.Model.AdminResister" %>
<%
    // This list must be set in servlet before forwarding:
    // request.setAttribute("adminList", dao.fetchAllAdmins());
    List<AdminResister> adminList = (List<AdminResister>) request.getAttribute("adminList");
%>
<html>
<head>
    <title>Admin Request For Login</title>
    <style>
        body {
            background: #1b1c3e;
            font-family: 'Segoe UI', sans-serif;
            color: white;
            padding: 40px;
        }

        h1 {
            color: white;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #2e2f4e;
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 16px;
            text-align: left;
            color: white;
        }

        th {
            background-color: #3f4064;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: #383a5a;
        }

        .status-approved {
            background-color: #28a745;
            color: white;
            padding: 6px 12px;
            border-radius: 5px;
            font-weight: bold;
        }

        .status-pending {
            background-color: #fd7e14;
            color: white;
            padding: 6px 12px;
            border-radius: 5px;
            font-weight: bold;
        }

        .status-rejected {
            background-color: #d9534f;
            color: white;
            padding: 6px 12px;
            border-radius: 5px;
            font-weight: bold;
        }

        select {
            padding: 6px 12px;
            border-radius: 8px;
            font-weight: bold;
            border: 2px solid #ccc;
            cursor: pointer;
            background-color: #f0ad4e;
            color: white;
        }

        .back-button {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #00bfff;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
        }

        .container {
            background-color: #2a2b4a;
            padding: 20px;
            border-radius: 15px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Admin Request For Login</h1>
    <table>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Email</th>
            <th>Password</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            if (adminList != null && !adminList.isEmpty()) {
                for (AdminResister admin : adminList) {
        %>
        <tr>
            <td><%= admin.getAdmin_id() %></td>
            <td><%= admin.getUsername() %></td>
            <td><%= admin.getEmail() %></td>
            <td><%= admin.getPassword() %></td>
            <td>
                <span class="status-<%= admin.getStatus() != null ? admin.getStatus().toLowerCase() : "pending" %>">
                    <%= admin.getStatus() != null ? admin.getStatus() : "Pending" %>
                </span>
            </td>
            <td>
                <form action="UpdateAdminStatus" method="post">
                    <!-- Pass admin's unique email -->
                    <input type="hidden" name="email" value="<%= admin.getEmail() %>" />

                    <select name="status"
                        onchange="this.style.backgroundColor=this.value==='Approved'?'#28a745':this.value==='Rejected'?'#d9534f':'#fd7e14'; this.style.color='white'; this.form.submit();">

                        <option value="Pending" <%= "Pending".equalsIgnoreCase(admin.getStatus()) ? "selected" : "" %>>Pending</option>
                        <option value="Approved" <%= "Approved".equalsIgnoreCase(admin.getStatus()) ? "selected" : "" %>>Approved</option>
                        <option value="Rejected" <%= "Rejected".equalsIgnoreCase(admin.getStatus()) ? "selected" : "" %>>Rejected</option>
                    </select>
                </form>
            </td>
        </tr>
        <%      }
            } else { %>
        <tr>
            <td colspan="6" style="text-align:center; color:#bbb;">No Admin Requests Found</td>
        </tr>
        <% } %>
    </table>

    <button class="back-button" onclick="window.history.back();">← Back</button>
</div>
</body>
</html>
