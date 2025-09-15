<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Order - Dealer Panel</title>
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

        /* Form Container */
        .form-container {
            background: rgba(255,255,255,0.05);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
            max-width: 900px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            font-size: 14px;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: rgba(255,255,255,0.1);
            color: #fff;
            font-size: 14px;
        }

        input:focus, textarea:focus {
            outline: none;
            background: rgba(255,255,255,0.2);
        }

        textarea {
            resize: none;
            height: 80px;
        }

        /* Button */
        .btn-submit {
            background: linear-gradient(135deg, #4e73df, #1cc88a);
            color: #fff;
            border: none;
            padding: 14px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            font-weight: bold;
            transition: transform 0.2s, background 0.3s;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            background: linear-gradient(135deg, #1cc88a, #4e73df);
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Grid for Items */
        .items-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
        }

        .items-grid input {
            width: 100%;
        }
    </style>
</head>
<body>

   
    <!-- Main Content -->
    <div class="main-content">
        <h1>➕ Create New Order</h1>

        <div class="form-container">
            <form action="save_order" method="post">
                
               
               <%
    String dealerName = (String) session.getAttribute("username");
%>
<div class="form-group">
    <label>Dealer Name</label>
    <input type="text" name="dealername" value="<%= dealerName %>" readonly>
    <!-- OR hide completely -->
    <!-- <input type="hidden" name="dealername" value="<%= dealerName %>"> -->
</div>

                <div class="form-group">
                    <label>Order Date</label>
                    <input type="text" name="orderDate" placeholder="19 nov 2025"required>
                </div>

                <div class="form-group">
                    <label>Delivery Date</label>
                    <input type="text" name="deliveryDate" placeholder="19 nov 2025" required>
                </div>

                <h3>🛒 Items</h3>
                <div class="items-grid">
                    <input type="text" name="productId" placeholder="Product ID" required>
                    <input type="text" name="productName" placeholder="Product Name" required>
                    <input type="number" name="quantity" placeholder="Quantity" required>
                    <input type="number" step="0.01" name="unitPrice" placeholder="Unit Price" required>
                </div>

                <div class="form-group">
                    <label>Total Amount</label>
                    <input type="number" step="0.01" name="totalAmount" required>
                </div>

                <div class="form-group">
                    <label>Delivery Address</label>
                    <textarea name="deliveryAddress" required></textarea>
                </div>

                <div class="form-group">
                    <label>Special Instructions</label>
                    <textarea name="instructions"></textarea>
                </div>

                <button type="submit" class="btn-submit">✅ Submit Order</button>
                <a href="${pageContext.request.contextPath}/BackToDealerDashBoard" 
   style="position:absolute;left:500px; padding:10px 20px; 
          background-color:#00CFFF; color:#1B1B2F; text-decoration:none; 
          border:none; border-radius:6px; cursor:pointer; font-size:16px; 
          font-weight:bold; display:inline-block;">
    ⬅ Back
</a>
            </form>
        </div>
    </div>

</body>
</html>
