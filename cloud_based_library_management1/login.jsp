<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Library Login</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background:
    linear-gradient(rgba(10,30,55,0.75),rgba(10,30,55,0.75)),
    url("https://images.unsplash.com/photo-1507842217343-583bb7270b66");
    background-size: cover;
    background-position: center;
    min-height: 100vh;
}

/* Navbar */
.navbar {
    background: #102b4e;
    padding: 15px;
}

.navbar-brand {
    color: white;
    font-size: 23px;
    font-weight: bold;
}

/* Login Box */
.login-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 85vh;
    padding: 25px;
}

.login-box {
    background: white;
    width: 100%;
    max-width: 430px;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.3);
}

.login-box h2 {
    color: #102b4e;
    text-align: center;
    font-weight: bold;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: gray;
    margin-bottom: 25px;
}

.form-label {
    font-weight: bold;
    color: #102b4e;
}

.form-control, .form-select {
    padding: 12px;
    border-radius: 8px;
}

.login-btn {
    background: #102b4e;
    color: white;
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    margin-top: 15px;
}

.login-btn:hover {
    background: #ffc107;
    color: #102b4e;
}

.register-link {
    text-align: center;
    margin-top: 20px;
}

.register-link a {
    color: #102b4e;
    font-weight: bold;
    text-decoration: none;
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            📚 Digital Library
        </a>
    </div>
</nav>

<!-- Login Form -->
<div class="login-container">

    <div class="login-box">

        <h2>Welcome Back!</h2>

        <p class="subtitle">
            Login to Your Digital Library Account
        </p>

           <form action="${pageContext.request.contextPath}/LoginServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Email Address</label>

                <input type="email"
                name="email"
                class="form-control"
                placeholder="Enter your email"
                required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>

                <input type="password"
                name="password"
                class="form-control"
                placeholder="Enter your password"
                required>
            </div>

            <div class="mb-3">
                <label class="form-label">Login As</label>

                <select name="role" class="form-select" required>
                    <option value="">Select Role</option>
                    <option value="Admin">Admin</option>
                    <option value="Student">Student</option>
                </select>
            </div>

            <button type="submit" class="login-btn">
                Login
            </button>

        </form>

        <div class="register-link">
            Don't have an account?
            <a href="register.jsp">Register Now</a>
        </div>

        <div class="text-center mt-3">
            <a href="index.jsp" style="color:#102b4e;">
                ← Back to Home
            </a>
        </div>

    </div>

</div>

</body>
</html>