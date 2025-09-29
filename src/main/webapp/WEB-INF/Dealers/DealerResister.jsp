<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dealer Registration</title>
  <style>
    /* Reset & Base */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: #0f0f2e;
      color: #fff;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }

    .container {
      background: #1a1a3d;
      padding: 30px;
      border-radius: 15px;
      width: 400px;
      box-shadow: 0 0 25px rgba(128, 0, 255, 0.4);
    }

    h2 {
      text-align: center;
      margin-bottom: 10px;
      font-size: 28px;
      color: #8a2be2;
    }

    p {
      text-align: center;
      margin-bottom: 20px;
      font-size: 14px;
      color: #c5c5c5;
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
      margin-bottom: 16px;
      border: none;
      outline: none;
      border-radius: 8px;
      background: #2a2a4d;
      color: #fff;
      font-size: 14px;
    }

    input:focus, textarea:focus {
      border: 1px solid #8a2be2;
      background: #333366;
    }

    button {
      width: 100%;
      padding: 12px;
      border: none;
      outline: none;
      background: linear-gradient(to right, #ff6600, #ff3300);
      color: #fff;
      border-radius: 8px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: 0.3s;
    }

    button:hover {
      opacity: 0.9;
    }

    .login-link {
      text-align: center;
      margin-top: 15px;
      font-size: 14px;
    }

    .login-link a {
      color: #ff6600;
      text-decoration: none;
      font-weight: bold;
    }

    .login-link a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

  <div class="container">
    <h2>Register Dealer</h2>
    <p>Create your dealer account</p>

    <form action="${pageContext.request.contextPath}/MyRegisterServlet" method="post">
      <label for="dealerName">Dealer Name</label>
      <input type="text" id="dealerName" name="dealerName" placeholder="Enter dealer name" required>

      <label for="email">Email ID</label>
      <input type="email" id="email" name="email" placeholder="Enter email" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter password" required>

     
      <label for="companyName">Company Name</label>
      <input type="text" id="companyName" name="companyName" placeholder="Enter company name" required>

      <label for="phone">Phone</label>
      <input type="tel" id="phone" name="phone" placeholder="Enter phone number" required>

      <label for="address">Address</label>
      <textarea id="address" name="address" rows="3" placeholder="Enter address" required></textarea>



      <button type="submit">Register</button>
    </form>

    <div class="login-link">
   Already have an account? 
   <a href="<%= request.getContextPath() %>/BackToLoginPage">Login</a>
</div>

  </div>

</body>
</html>
