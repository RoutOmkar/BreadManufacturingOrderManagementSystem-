<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Bread Manufacturing System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        body {
            background: linear-gradient(135deg, #006699, #00aaff);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            background: #fff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 400px;
        }
        .login-card h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #006699;
        }
        .btn-custom {
            background-color: #006699;
            color: #fff;
            border-radius: 25px;
        }
        .btn-custom:hover {
            background-color: #005580;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <h3>Login</h3>
        <form action="AuthServlet" method="post">
            <div class="mb-3">
                <label for="email" class="form-label">Email / Username</label>
                <input type="text" class="form-control" id="email" name="username" required>
            </div>

            <div class="mb-3">
                <label for="pwd" class="form-label">Password</label>
                <input type="password" class="form-control" id="pwd" name="password" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Login As</label>
                <select class="form-select" name="role" required>
                    <option value="">-- Select Role --</option>
                    <option value="admin">Admin</option>
                    <option value="dealer">Dealer</option>
                </select>
            </div>

            <button type="submit" class="btn btn-custom w-100">Login</button>
        </form>

        <div class="text-center mt-3">
            <a href="dealer/register.jsp">New Dealer? Register here</a>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
