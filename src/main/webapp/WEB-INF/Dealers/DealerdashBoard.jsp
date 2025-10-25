<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dealer Dashboard - Bread Factory</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #1e1e2f;
            color: #fff;
            display: flex;
            flex-direction: row;
        }

        /* Sidebar */
        .sidebar {
            width: 240px;
            background: #232946;
            height: 100vh;
            padding: 20px 0;
            position: fixed;
            top: 0;
            left: 0;
            overflow-y: auto;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #fff;
        }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #ddd;
            text-decoration: none;
            font-size: 15px;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: #2a2f4f;
            color: #fff;
        }

        /* Main Content */
        .main-content {
            margin-left: 240px;
            padding: 30px;
            flex: 1;
        }

        .main-content h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .main-content p {
            color: #bbb;
            margin-bottom: 30px;
        }

        /* Card Grid */
        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .card {
            background: #2a2f4f;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            margin: 0;
            font-size: 16px;
            color: #fff;
        }

        .card p {
            font-size: 20px;
            font-weight: bold;
            margin-top: 10px;
            color: #f4d35e;
        }

        .card img {
            width: 100%;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            margin-top: 10px;
        }

        /* Recent Orders Section */
        .recent-orders {
            margin-top: 40px;
            background: #2a2f4f;
            padding: 20px;
            border-radius: 12px;
            overflow-x: auto;
        }

        .recent-orders h2 {
            margin: 0 0 15px 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: #ddd;
            min-width: 400px;
        }

        table th, table td {
            padding: 12px;
            text-align: left;
        }

        table th {
            background: #1e2238;
        }

        table tr:nth-child(even) {
            background: #232946;
        }

        /* 🔹 Responsive Design */
        @media (max-width: 1024px) {
            .main-content {
                margin-left: 200px;
                padding: 20px;
            }
            .sidebar {
                width: 200px;
            }
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }
            .main-content {
                margin-left: 0;
                padding: 20px;
            }
            .sidebar a {
                text-align: center;
                padding: 10px;
            }
        }

        @media (max-width: 480px) {
            .main-content h1 {
                font-size: 22px;
                text-align: center;
            }
            .card-container {
                grid-template-columns: 1fr;
            }
            table th, table td {
                padding: 8px;
                font-size: 13px;
            }
            .sidebar h2 {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h2>🍞Dealer DashBoard</h2>
        
        <a href="${pageContext.request.contextPath}/DealerOredrs">➕ Create Order</a>
        <a href="${pageContext.request.contextPath}/SeeDealerOredrs">📑 View Requests</a>
        <a href="${pageContext.request.contextPath}/tracorder">📍 Track Order</a>
        <a href="${pageContext.request.contextPath}/BackToLoginPage" 
           style="margin:15px; display:block; padding:10px 20px; 
                  background-color:#00CFFF; color:#1B1B2F; text-decoration:none; 
                  border:none; border-radius:6px; cursor:pointer; font-size:16px; 
                  font-weight:bold; text-align:center;">
           ⬅ Logout
        </a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <%
            String dealerName = (String) session.getAttribute("username");
        %>
        <h1>Welcome <%= dealerName %></h1>

        <!-- Cards -->
        <div class="card-container">
            <div class="card">
                <h3>Total Orders</h3>
                <p>120</p>
                <img src="https://images.unsplash.com/photo-1678384655747-afbfdc321a15?q=80&w=2940&auto=format&fit=crop" alt="total Orders">
            </div>
            <div class="card">
                <h3>Orders in Production</h3>
                <p>45</p>
                <img src="https://images.unsplash.com/photo-1621546397403-0169d586abd9?q=80&w=2940&auto=format&fit=crop" alt="production Orders">
            </div>
            <div class="card">
                <h3>Pending Orders</h3>
                <p>10</p>
                <img src="https://images.unsplash.com/photo-1585735633320-d24595a213a1?q=80&w=3087&auto=format&fit=crop" alt="Pending Orders">
            </div>
            <div class="card">
                <h3>Completed Orders</h3>
                <p>180</p>
                <img src="https://plus.unsplash.com/premium_photo-1661499632664-bf7cb3b37252?q=80&w=2940&auto=format&fit=crop" alt="Completed Orders">
            </div>
            <div class="card">
                <h3>Daily Orders</h3>
                <p>350 Loaves</p>
                <img src="https://plus.unsplash.com/premium_photo-1661432968592-c88e7222e74a?q=80&w=2940&auto=format&fit=crop" alt="Daily Orders">
            </div>
        </div>

        <!-- Recent Orders -->
        <div class="recent-orders">
            <h2>📋 Recent Orders</h2>
            <table>
                <tr>
                    <th>Order ID</th>
                    <th>Item</th>
                    <th>Quantity</th>
                    <th>Status</th>
                </tr>
                <tr>
                    <td>#101</td>
                    <td>Bread Loaf</td>
                    <td>50</td>
                    <td>Pending</td>
                </tr>
                <tr>
                    <td>#102</td>
                    <td>Burger Buns</td>
                    <td>200</td>
                    <td>In Production</td>
                </tr>
                <tr>
                    <td>#103</td>
                    <td>Cakes</td>
                    <td>15</td>
                    <td>Completed</td>
                </tr>
            </table>
        </div>
    </div>
</body>
</html>
	