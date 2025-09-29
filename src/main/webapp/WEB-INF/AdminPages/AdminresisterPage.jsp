<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Registration</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #1B1B2F; /* Dark background like your login */
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .card {
      background-color: #22223B;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.7);
      width: 350px;
      text-align: center;
      color: #C9C9F2;
    }

    .card h1 {
      margin-bottom: 10px;
      color: #7B5CFF; /* purple heading */
    }

    .card p {
      margin-bottom: 20px;
      font-size: 14px;
      color: #aaa;
    }

    .form-group {
      text-align: left;
      margin-bottom: 15px;
    }

    .form-group label {
      display: block;
      margin-bottom: 5px;
      font-size: 14px;
      color: #C9C9F2;
    }

    .form-group input {
      width: 100%;
      padding: 10px;
      border: none;
      border-radius: 6px;
      background-color: #2E2E4D;
      color: white;
      font-size: 14px;
    }

    .form-group input::placeholder {
      color: #aaa;
    }

    .btn {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 6px;
      background: linear-gradient(90deg, #FF512F, #DD2476); /* orange-red gradient */
      color: white;
      font-size: 16px;
      cursor: pointer;
      margin-top: 10px;
      font-weight: bold;
    }

    .btn:hover {
      opacity: 0.9;
    }
  </style>
</head>
<body>
  <div class="card">
    <h1>Register Admins</h1>
    <p>Create your account to get started</p>
    <form action="MyregisterAdmins" method="post">
      <div class="form-group">
        <label>Username</label>
        <input type="text" name="username" placeholder="Enter your username" required>
      </div>
      <div class="form-group">
        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>
      </div>
      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>
      </div>
      <button type="submit" class="btn">Register</button>
    </form>
        <div class="login-link"style="margin-top:10px;">
   Already have an account? 
   <a href="<%= request.getContextPath() %>/BackToLoginPage">Login</a>
</div>
  </div>
</body>
</html>

