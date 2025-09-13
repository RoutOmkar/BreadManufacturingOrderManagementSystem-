<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bread Manufacturing Dashboard</title>
    <meta name="description" content="Professional bread manufacturing dashboard for monitoring production, orders, and operations">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, hsl(234, 40%, 15%), hsl(250, 40%, 20%));
            color: hsl(0, 0%, 95%);
            min-height: 100vh;
        }

        /* Hamburger button for mobile */
        .hamburger {
            display: none;
            position: fixed;
            top: 20px;
            left: 20px;
            font-size: 28px;
            cursor: pointer;
            color: white;
            z-index: 1100;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 256px;
            height: 100vh;
            background: rgba(45, 45, 60, 0.6);
            backdrop-filter: blur(10px);
            position: fixed;
            left: 0;
            top: 0;
            padding: 24px;
            box-shadow: 2px 0 15px rgba(0, 0, 0, 0.4);
            color: hsl(0, 0%, 98%);
            border-right: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease-in-out;
            z-index: 1000;
            transform: translateX(-100%);
        }

        .sidebar.show {
            transform: translateX(0);
        }

        /* Sidebar Header */
        .sidebar-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .sidebar-header h2 {
            font-size: 24px;
            font-weight: bold;
            color: hsl(0, 0%, 98%);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .wheat-icon {
            width: 32px;
            height: 32px;
            display: inline-block;
        }

        /* Sidebar Navigation Buttons */
        .sidebar-nav {
            display: flex;
            align-items: center;
            gap: 12px;
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            color: hsl(0, 0%, 75%);
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: none;
            background: none;
            cursor: pointer;
            text-align: left;
            font-size: 16px;
        }

        .nav-icon {
            width: 20px;
            height: 20px;
        }

        .sidebar-nav:hover {
            background: linear-gradient(45deg, hsl(250, 84%, 54%), hsl(204, 100%, 67%));
            color: white;
            transform: translateX(5px);
            box-shadow: 0 4px 15px rgba(204, 153, 255, 0.2);
        }

        .sidebar-divider {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            margin: 32px 0 16px 0;
            padding-top: 16px;
        }
        
        /* Main Content */
        .main-content {
            padding: 32px;
            opacity: 0;
            transform: translateY(20px);
            transition: opacity 1s ease-out, transform 1s ease-out;
        }

        .main-content.fade-in {
            opacity: 1;
            transform: translateY(0);
        }
        
        .main-header {
            margin-bottom: 32px;
            color: hsl(0, 0%, 95%);
        }

        .main-header h1 {
            font-size: 36px;
            font-weight: bold;
            color: hsl(0, 0%, 98%);
            margin-bottom: 8px;
        }

        .main-header p {
            color: hsl(220, 9%, 70%);
            font-size: 18px;
        }

        /* Dashboard Cards */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 48px;
        }

        .dashboard-card {
            position: relative;
            overflow: hidden;
            border-radius: 24px;
            padding: 24px;
            color: white;
            font-size: 18px;
            font-weight: bold;
            background-size: cover;
            background-position: center;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            transition: all 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            cursor: pointer;
            min-height: 160px;
            opacity: 0;
            transform: translateY(30px);
        }

        .dashboard-card:hover {
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.6);
        }

        .dashboard-card::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(0,0,0,0.2), rgba(0,0,0,0.6));
            border-radius: 24px;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .dashboard-card:hover::after {
            background: linear-gradient(135deg, rgba(0,0,0,0.1), rgba(0,0,0,0.3));
        }

        .dashboard-card-content {
            position: relative;
            z-index: 10;
        }

        .dashboard-card-value {
            display: block;
            font-size: 32px;
            margin-top: 8px;
            background: rgba(0,0,0,0.4);
            padding: 4px 12px;
            border-radius: 12px;
            display: inline-block;
        }

        /* Card Background Images */
        .card-dealers {
            background-image: url('https://images.unsplash.com/photo-1598373182133-52452f7691ef?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');
        }

        .card-production {
            background-image: url('https://images.unsplash.com/photo-1509440159596-0249088772ff?q=80&w=2944&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');
        }

        .card-pending {
            background-image: url('https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80');
        }

        .card-completed {
            background-image: url('https://images.unsplash.com/photo-1608198093002-ad4e005484ec?q=80&w=3132&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');
        }

        .card-daily {
            background-image: url('https://images.unsplash.com/photo-1586190848861-99aa4a171e90?auto=format&fit=crop&w=800&q=80');
        }

        .card-materials {
            background-image: url('https://images.unsplash.com/photo-1523294587484-bae6cc870010?q=80&w=3102&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');
        }

        /* Orders Table */
        .orders-section {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(5px);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            animation: slideIn 1s ease-out;
            color: hsl(0, 0%, 95%);
        }

        .orders-header {
            padding: 24px;
        }

        .orders-header h2 {
            font-size: 24px;
            font-weight: bold;
            color: hsl(0, 0%, 98%);
            margin-bottom: 24px;
        }

        .orders-table {
            width: 100%;
            border-collapse: collapse;
        }

        .orders-table th {
            padding: 16px;
            text-align: left;
            background: rgba(0, 0, 0, 0.2);
            color: hsl(0, 0%, 98%);
            font-weight: 600;
        }

        .orders-table td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .orders-table tbody tr:nth-child(even) {
            background: rgba(0, 0, 0, 0.05);
        }

        .orders-table tbody tr:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: scale(1.01);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* Status Badges */
        .status-badge {
            padding: 4px 12px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
        }

        .status-completed {
            background: hsl(142, 76%, 36%);
            color: white;
        }

        .status-production {
            background: hsl(45, 100%, 50%);
            color: hsl(234, 15%, 15%);
        }

        .status-pending {
            background: transparent;
            color: hsl(0, 0%, 95%);
            border: 1px solid hsl(0, 0%, 95%);
        }

        /* Animations */
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes bounce-in {
            0% {
                opacity: 0;
                transform: scale(0.5);
            }
            70% {
                opacity: 1;
                transform: scale(1.1);
            }
            100% {
                transform: scale(1);
            }
        }

        .nav-icon {
            animation: bounce-in 0.6s ease-out;
            animation-delay: var(--delay, 0s);
        }

        /* Responsive Design */
        @media (min-width: 1025px) {
            .sidebar {
                transform: translateX(0);
                position: fixed;
            }
            .main-content {
                margin-left: 256px;
            }
        }

        @media (max-width: 1024px) {
            .hamburger {
                display: block;
            }
            .main-content {
                padding-top: 80px; /* Adjust padding to not be hidden by hamburger */
            }
        }

        @media (max-width: 768px) {
            .main-content {
                padding: 16px;
            }
            .cards-grid {
                grid-template-columns: 1fr;
            }
            .main-header h1 {
                font-size: 28px;
            }
            .orders-table {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <button class="hamburger" onclick="toggleSidebar()">☰</button>
    <div class="sidebar">
        <div class="sidebar-header">
            <h2>
                <span class="wheat-icon">🌾</span>
                Bread Factory
            </h2>
        </div>
        
        <nav>
            <button class="sidebar-nav" onclick="navigateTo('dashboard')">
                <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                    <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                </svg>
                Dashboard
            </button>
            <button class="sidebar-nav" onclick="navigateTo('dealers')">
                <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path>
                    <circle cx="9" cy="7" r="4"></circle>
                    <path d="M22 21v-2a4 4 0 0 0-3-3.87"></path>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                </svg>
                Dealers
            </button>
            <button class="sidebar-nav" onclick="navigateTo('orders')">
                <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="9" cy="21" r="1"></circle>
                    <circle cx="20" cy="21" r="1"></circle>
                    <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                </svg>
                Orders
            </button>
            <button class="sidebar-nav" onclick="window.location.href='<%=request.getContextPath()%>/requestAcceptByAdmin'">
                <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M2 20a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V8l-7 5V8l-7 5V4a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2z"></path>
                </svg>
                Production
            </button>
           <button class="sidebar-nav" onclick="window.location.href='Managedealers'">
    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
    </svg>
    Manage Dealers
</button>

       <button class="sidebar-nav" onclick="window.location.href='<%=request.getContextPath()%>/myaddDealers'">
    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <polyline points="22,12 18,12 15,21 9,3 6,12 2,12"></polyline>
    </svg>
    Add Dealer
</button>

            
            <div class="sidebar-divider">
                <button class="sidebar-nav" onclick="logout()">
                    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                        <polyline points="16,17 21,12 16,7"></polyline>
                        <line x1="21" y1="12" x2="9" y2="12"></line>
                    </svg>
                    Logout
                </button>
            </div>
        </nav>
    </div>

    <main class="main-content">
        <div class="main-header">
            <h1 style="margin-left:60px;">Welcome, Admin</h1>
            <p style="margin-top:30px;">Monitor your bread manufacturing operations</p>
        </div>
        
        <div class="cards-grid">
            <div class="dashboard-card card-dealers" onclick="viewDetails('dealers')">
                <div class="dashboard-card-content">
                    <div>Total Dealers</div>
                    <span class="dashboard-card-value">12</span>
                </div>
            </div>
            
            <div class="dashboard-card card-production" onclick="viewDetails('production')">
                <div class="dashboard-card-content">
                    <div>Orders in Production</div>
                    <span class="dashboard-card-value">45</span>
                </div>
            </div>
            
            <div class="dashboard-card card-pending" onclick="viewDetails('pending')">
                <div class="dashboard-card-content">
                    <div>Pending Orders</div>
                    <span class="dashboard-card-value">10</span>
                </div>
            </div>
            
            <div class="dashboard-card card-completed" onclick="viewDetails('completed')">
                <div class="dashboard-card-content">
                    <div>Completed Orders</div>
                    <span class="dashboard-card-value">180</span>
                </div>
            </div>
            
            <div class="dashboard-card card-daily" onclick="viewDetails('daily')">
                <div class="dashboard-card-content">
                    <div>Daily Production</div>
                    <span class="dashboard-card-value">1200 Loaves</span>
                </div>
            </div>
            
            <div class="dashboard-card card-materials" onclick="viewDetails('materials')">
                <div class="dashboard-card-content">
                    <div>Raw Material Stock</div>
                    <span class="dashboard-card-value">500 kg</span>
                </div>
            </div>
        </div>

        <div class="orders-section">
            <div class="orders-header">
                <h2>Recent Orders</h2>
            </div>
            
            <div style="overflow-x: auto;">
                <table class="orders-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Dealer</th>
                            <th>Product</th>
                            <th>Quantity</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr onclick="viewOrder('#ORD-001')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-001</td>
                            <td>City Bakehouse</td>
                            <td>Wheat Bread</td>
                            <td>200 Loaves</td>
                            <td><span class="status-badge status-production">In Production</span></td>
                        </tr>
                        <tr onclick="viewOrder('#ORD-002')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-002</td>
                            <td>Corner Bakery</td>
                            <td>Multigrain Bread</td>
                            <td>150 Loaves</td>
                            <td><span class="status-badge status-pending">Pending</span></td>
                        </tr>
                        <tr onclick="viewOrder('#ORD-003')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-003</td>
                            <td>Downtown Deli</td>
                            <td>White Bread</td>
                            <td>300 Loaves</td>
                            <td><span class="status-badge status-completed">Completed</span></td>
                        </tr>
                        <tr onclick="viewOrder('#ORD-004')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-004</td>
                            <td>Fresh Bakery Co</td>
                            <td>Sourdough Bread</td>
                            <td>100 Loaves</td>
                            <td><span class="status-badge status-production">In Production</span></td>
                        </tr>
                        <tr onclick="viewOrder('#ORD-005')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-005</td>
                            <td>Artisan Breads Ltd</td>
                            <td>Rye Bread</td>
                            <td>75 Loaves</td>
                            <td><span class="status-badge status-pending">Pending</span></td>
                        </tr>
                        <tr onclick="viewOrder('#ORD-006')">
                            <td style="font-family: monospace; font-weight: 600;">#ORD-006</td>
                            <td>Bread Basket Store</td>
                            <td>Whole Grain Bread</td>
                            <td>250 Loaves</td>
                            <td><span class="status-badge status-completed">Completed</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

   <script>
    // Navigation functionality
    function navigateTo(section) {
        console.log('Navigating to:', section);

        // Reset all navigation buttons
        document.querySelectorAll('.sidebar-nav').forEach(btn => {
            btn.style.background = 'none';
            btn.style.color = 'hsl(0, 0%, 75%)';
        });

        // Set the active button's style
        event.target.closest('.sidebar-nav').style.background = 'linear-gradient(45deg, hsl(250, 84%, 54%), hsl(204, 100%, 67%))';
        event.target.closest('.sidebar-nav').style.color = 'white';

        // Close the sidebar on mobile after navigating
        const sidebar = document.querySelector('.sidebar');
        if (window.innerWidth <= 1024) {
            sidebar.classList.remove('show');
        }
    }

    // Card click handlers
    function viewDetails(cardType) {
        console.log('Viewing details for:', cardType);
    }

    // Order click handler
    function viewOrder(orderId) {
        console.log('Viewing order:', orderId);
    }

    // Logout functionality
    function logout() {
        if (confirm('Are you sure you want to logout?')) {
            console.log('Logging out...');
        }
    }

    // New function to toggle sidebar visibility
    function toggleSidebar() {
        const sidebar = document.querySelector('.sidebar');
        sidebar.classList.toggle('show');
    }

    // Add smooth animations on page load
    document.addEventListener('DOMContentLoaded', function () {
        const mainContent = document.querySelector('.main-content');
        mainContent.classList.add('fade-in');

        const cards = document.querySelectorAll('.dashboard-card');
        cards.forEach((card, index) => {
            setTimeout(() => {
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, index * 100);
        });

        // Apply bounce-in to nav icons on load
        document.querySelectorAll('.nav-icon').forEach((icon, index) => {
            icon.style.setProperty('--delay', `${index * 0.1}s`);
        });
    });

    // Add hover effects for better interactivity
    document.querySelectorAll('.orders-table tbody tr').forEach(row => {
        row.style.cursor = 'pointer';
    });
</script>

</body>
</html>