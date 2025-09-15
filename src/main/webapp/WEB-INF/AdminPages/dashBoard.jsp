<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Bread Farm House </title>

<style>
/* Reset & Base Styling */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background: #1f1f3b; /* Dashboard main background */
	color: #ffffff;
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

/* Navbar */
nav {
	background-color: #23233f; /* Sidebar/nav background */
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 12px 20px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.5);
}

nav .logo {
	font-size: 22px;
	font-weight: bold;
	color: #7b5fff; /* Bright accent for logo */
}

nav ul {
	list-style: none;
	display: flex;
	gap: 15px;
}

nav ul li a {
	text-decoration: none;
	color: #ffffff;
	padding: 8px 15px;
	border-radius: 20px;
	transition: background 0.3s ease, color 0.3s ease;
}

nav ul li a:hover {
	background: linear-gradient(45deg, #7b5fff, #4db4ff); /* Hover gradient */
	color: #ffffff;
}

.menu-toggle {
	display: none;
	cursor: pointer;
	font-size: 24px;
	color: #ffffff;
}

/* Container */
.container {
	flex: 1;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 20px;
	background: #1f1f3b; /* Match dashboard */
}

.register-box {
	background: #1a1a33; /* Card background */
	border-radius: 12px;
	padding: 35px 30px;
	width: 100%;
	max-width: 450px;
	box-shadow: 0 0 15px rgba(123, 95, 255, 0.3); /* soft accent shadow */
}

.register-box h2 {
	text-align: center;
	font-size: 1.8rem;
	margin-bottom: 8px;
	color: #7b5fff; /* Accent color */
}

.register-box p.subtitle {
	text-align: center;
	font-size: 0.95rem;
	color: #aaa;
	margin-bottom: 25px;
}

label {
	font-weight: 600;
	font-size: 0.875rem;
	color: #ddd;
	margin-bottom: 6px;
	display: block;
}

input, select {
	width: 100%;
	padding: 10px 14px;
	font-size: 1rem;
	border: 1px solid #444;
	border-radius: 6px;
	background: #2a2a44;
	color: white;
	margin-bottom: 15px;
}

input:focus, select:focus {
	border-color: #7b5fff; /* Accent color on focus */
	outline: none;
}

/* Button */
.register-btn {
	width: 100%;
	background: linear-gradient(to right, #ff6a00, #ff3d00); /* Orange gradient */
	border: none;
	color: white;
	font-weight: 600;
	padding: 12px 0;
	font-size: 1rem;
	border-radius: 6px;
	cursor: pointer;
	transition: opacity 0.3s ease;
}

.register-btn:hover {
	opacity: 0.85;
}

.login-section {
	margin-top: 18px;
	text-align: center;
	font-size: 0.9rem;
	color: #bbb;
}

.login-section a {
	color: #7b5fff; /* Accent link color */
	text-decoration: none;
	font-weight: 600;
}

.login-section a:hover {
	text-decoration: underline;
}

/* Responsive Navbar */
@media ( max-width : 768px) {
	nav ul {
		flex-direction: column;
		background-color: #23233f;
		position: absolute;
		top: 60px;
		right: 0;
		display: none;
		padding: 10px;
		width: 200px;
	}
	nav ul.show {
		display: flex;
	}
	.menu-toggle {
		display: block;
	}
}
</style>

<script>
	function toggleMenu() {
		document.getElementById("menu").classList.toggle("show");
	}

	function validatePassword() {
		const pass = document.getElementById("password").value;
		const confirmPass = document.getElementById("confirmPassword").value;
		if (pass !== confirmPass) {
			alert("Passwords do not match!");
			return false;
		}
		return true;
	}
</script>
</head>
<body>

	<!-- Navbar -->
	<nav>
		<div class="logo">Resister Here !</div>
		<div class="menu-toggle" onclick="toggleMenu()">☰</div>
		<ul id="menu">
			<li><a href="<%=request.getContextPath()%>/DealerResister">Dealer</a></li>
			<li><a href="<%=request.getContextPath()%>/ResisterAdminsPage">Admin</a></li>
		</ul>
	</nav>

	<!-- Registration Section -->
	<div class="container">
		<div class="register-box">
			<h2>Login</h2>
			<p class="subtitle">Login your account to get started</p>

			<form action="RegisterServlet" method="post"
				onsubmit="return validatePassword()">
				<label for="fullname">Full Name</label> <input type="text"
					id="fullname" name="username" placeholder="Enter your full name"
					required> <label for="password">Password</label> <input
					type="password" id="password" name="mypassword"
					placeholder="Enter your password" required> <label
					for="role">Select Role</label> <select id="role" name="rolee"
					required>
					<option value="admin">Admin</option>
					<option value="dealer">Dealer</option>
					<option value="AddAdmin">Additional Admin</option>
				</select>


				<button type="submit" class="register-btn">Login</button>
			</form>


		</div>
	</div>

</body>
</html>
