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
        }

        .recent-orders h2 {
            margin: 0 0 15px 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: #ddd;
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
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>🍞Dealer DashBoard</h2>
        
       
        <a href="${pageContext.request.contextPath}/DealerOredrs">➕ Create Order</a>
        
        <a href="${pageContext.request.contextPath}/SeeDealerOredrs">📑 view Requests</a>
        <a href="track_order.jsp">📍 Track Order</a>
        <a href="">🚪 Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h1>Welcome, Dealer</h1>
        <p>Monitor and manage your bread orders here.</p>

        <!-- Cards -->
        <div class="card-container">
            <div class="card">
                <h3>Total Orders</h3>
                <p>120</p>
                <img src="../image/total2.jpg" alt="total Orders">
            </div>
            <div class="card">
                <h3>Orders in Production</h3>
                <p>45</p>
                <img src="../image/production.jpg" alt="production Orders">
            </div>
            <div class="card">
                <h3>Pending Orders</h3>
                <p>10</p>
                <img src="../image/pending.jpg" alt="Pending Orders">
            </div>
            <div class="card">
                <h3>Completed Orders</h3>
                <p>180</p>
                <img src="../image/completed.jpg" alt="competed Orders">
            </div>
            <div class="card">
                <h3>Daily Orders</h3>
                <p>350 Loaves</p>
                <img src="../image/daily.jpg" alt="Daily Orders">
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
