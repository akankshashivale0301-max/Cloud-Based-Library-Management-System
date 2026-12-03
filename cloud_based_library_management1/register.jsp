<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Registration</title>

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

.navbar {
    background: #102b4e;
    padding: 15px;
}

.navbar-brand {
    color: white;
    font-size: 23px;
    font-weight: bold;
}

.register-container {
    display: flex;
    justify-content: center;
    padding: 35px 15px;
}

.register-box {
    background: white;
    width: 100%;
    max-width: 500px;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.3);
}

h2 {
    text-align: center;
    color: #102b4e;
    font-weight: bold;
}

.subtitle {
    text-align: center;
    color: gray;
    margin-bottom: 25px;
}

.form-label {
    color: #102b4e;
    font-weight: bold;
}

.form-control {
    padding: 11px;
    border-radius: 8px;
}

.register-btn {
    width: 100%;
    padding: 12px;
    background: #102b4e;
    color: white;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    margin-top: 15px;
}

.register-btn:hover {
    background: #ffc107;
    color: #102b4e;
}

.login-link {
    text-align: center;
    margin-top: 20px;
}

.login-link a {
    color: #102b4e;
    font-weight: bold;
    text-decoration: none;
}
</style>
</head>

<body>

<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            📚 Digital Library
        </a>
    </div>
</nav>

<div class="register-container">

    <div class="register-box">

        <h2>Create Account</h2>

        <p class="subtitle">
            Join Our Digital Library
        </p>

         <form action="<%=request.getContextPath()%>/studentRegister"
      method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name"
                class="form-control"
                placeholder="Enter your full name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email"
                class="form-control"
                placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="tel" name="phone"
                class="form-control"
                placeholder="Enter phone number"
                pattern="[0-9]{10}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password"
                class="form-control"
                placeholder="Create password"
                minlength="8" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirm Password</label>
                <input type="password" name="confirmPassword"
                class="form-control"
                placeholder="Confirm password" required>
            </div>

            <button type="submit" class="register-btn">
                Register Now
            </button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="login.jsp">Login Here</a>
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