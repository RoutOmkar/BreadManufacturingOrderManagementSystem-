<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dealer Registration by Admin</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", sans-serif;
        }

        /* Background */
        body {
            background: linear-gradient(135deg, #1e1b3a, #0f0e1e);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            padding: 20px;
        }

        /* Dealer Registration Form */
        .container {
            background: #0b1a34; /* Navy Blue */
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 16px;
            padding: 40px 50px;
            width: 95%;
            max-width: 700px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.4);
            color: #f5f5f5;
            margin-bottom: 20px;
        }

        .container h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 26px;
            font-weight: bold;
            color: #e6e8ff;
        }

        /* Form Elements */
        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            font-size: 14px;
            color: #bfc6ff;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px 14px;
            border-radius: 10px;
            border: 1px solid #2a2f4d;
            background: rgba(255, 255, 255, 0.08);
            color: #fff;
            font-size: 16px;
            outline: none;
            transition: all 0.3s ease;
        }

        /* Blue Glow Animation on Focus */
        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 12px #3b82f6;
            animation: glow 1.5s ease-in-out infinite alternate;
        }

        @keyframes glow {
            0% { box-shadow: 0 0 8px #3b82f6; }
            100% { box-shadow: 0 0 16px #60a5fa; }
        }

        /* Buttons */
        .submit-btn, .view-btn {
            width: 100%;
            padding: 14px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .submit-btn {
            background: linear-gradient(135deg, #1d4ed8, #2563eb);
            color: white;
        }

        .submit-btn:hover {
            box-shadow: 0 0 15px #3b82f6;
            transform: scale(1.03);
        }

        .view-btn {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid #3b82f6;
            color: #3b82f6;
        }

        .view-btn:hover {
            background: #3b82f6;
            color: white;
            box-shadow: 0 0 15px #3b82f6;
            transform: scale(1.03);
        }

        /* What's New Section */
        .whats-new {
            background: rgba(11, 26, 52, 0.8);
            border-radius: 8px;
            padding: 15px 20px;
            max-width: 700px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
            font-size: 14px;
            color: #e6e8ff;
        }

        .whats-new h3 {
            font-size: 16px;
            margin-bottom: 8px;
            font-weight: bold;
            color: #93c5fd;
        }

        .whats-new ul {
            list-style: "✨ ";
            padding-left: 18px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 25px;
                max-width: 95%;
            }
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Dealer Registration by Admin</h2>
        <form action="adddealerByAdmin" id="dealerForm" >
            <div class="form-group">
                <label for="dealerName">Dealer Name</label>
                <input type="text" id="dealerName" placeholder="Enter Dealer Name" required>
            </div>
            <div class="form-group">
                <label for="company">Company</label>
                <input type="text" id="company" placeholder="Enter Company Name">
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" placeholder="Enter Email" required>
            </div>
            <div class="form-group">
                <label for="phone">Phone</label>
                <input type="tel" id="phone" placeholder="Enter Phone Number" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" placeholder="Create Password" required>
            </div>
            <div class="form-group">
                <label for="address">Address</label>
                <textarea id="address" rows="2" placeholder="Enter Address" required></textarea>
            </div>

            <button type="submit" class="submit-btn">Register Dealer</button>
            <button type="button" class="view-btn" onclick="viewDealers()">View Dealers</button>
        </form>
    </div>


    <script>
        document.getElementById("dealerForm").addEventListener("submit", function(e){
            e.preventDefault();
            alert("✅ Dealer Registered Successfully!");
            this.reset();
        });

        function viewDealers() {
            alert("Redirecting to Dealer List Page...");
        }
    </script>
</body>
</html>