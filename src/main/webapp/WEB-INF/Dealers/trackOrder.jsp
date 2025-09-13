<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Track Order - Dealer Panel</title>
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

        /* Sidebar */
        .sidebar {
            width: 240px;
            background: #1c1c2b;
            color: white;
            display: flex;
            flex-direction: column;
            padding: 20px 0;
            position: fixed;
            height: 100%;
            box-shadow: 2px 0px 8px rgba(0,0,0,0.4);
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 20px;
        }

        .sidebar a {
            padding: 12px 20px;
            text-decoration: none;
            color: white;
            display: block;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background: #34495e;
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

        /* Search Box */
        .track-box {
            background: rgba(255,255,255,0.05);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
            max-width: 800px;
            margin-bottom: 25px;
        }

        .track-box input[type="text"] {
            padding: 12px;
            width: 60%;
            border-radius: 6px;
            border: none;
            margin-right: 10px;
        }

        .track-box button {
            padding: 12px 20px;
            border: none;
            border-radius: 6px;
            background: #27ae60;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        .track-box button:hover {
            background: #1e8449;
        }

        /* Order Status Card */
        .order-status {
            background: rgba(255,255,255,0.05);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
            max-width: 800px;
        }

        .order-status h2 {
            margin-bottom: 15px;
        }

        /* Timeline */
        .timeline {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
            position: relative;
        }

        .timeline::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 0;
            right: 0;
            height: 4px;
            background: rgba(255,255,255,0.2);
            z-index: 1;
        }

        .step {
            position: relative;
            text-align: center;
            flex: 1;
            z-index: 2;
        }

        .step .circle {
            width: 28px;
            height: 28px;
            background: #555;
            border-radius: 50%;
            margin: 0 auto;
            margin-bottom: 8px;
            line-height: 28px;
            font-size: 14px;
        }

        .step.active .circle {
            background: #1cc88a;
            box-shadow: 0 0 10px #1cc88a;
        }

        .step span {
            font-size: 12px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Dealer Panel</h2>
        <a href="dashboard.jsp">🏠 Dashboard</a>
        <a href="register.jsp">📝 Register</a>
        <a href="create_order.jsp">➕ Create Order</a>
        <a href="my_orders.jsp">📦 My Orders</a>
        <a href="order_details.jsp">📑 Order Details</a>
        <a href="track_order.jsp">📍 Track Order</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h1>📍 Track Your Order</h1>

        <!-- Search Box -->
        <div class="track-box">
            <form method="get" action="track_order.jsp">
                <input type="text" name="orderId" placeholder="Enter Order ID..." required>
                <button type="submit">Track Order</button>
            </form>
        </div>

        <!-- Order Status Display -->
        <div class="order-status">
            <h2>Order ID: ORD12345</h2>
            <p><strong>Current Status:</strong> In Production</p>

            <!-- Timeline -->
            <div class="timeline">
                <div class="step active">
                    <div class="circle">✔</div>
                    <span>Pending</span>
                </div>
                <div class="step active">
                    <div class="circle">✔</div>
                    <span>Accepted</span>
                </div>
                <div class="step active">
                    <div class="circle">✔</div>
                    <span>In Production</span>
                </div>
                <div class="step">
                    <div class="circle">4</div>
                    <span>Shipped</span>
                </div>
                <div class="step">
                    <div class="circle">5</div>
                    <span>Delivered</span>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
