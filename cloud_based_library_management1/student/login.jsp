<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">
</head>

<body>

<div class="container mt-5">
    <div class="card p-4 mx-auto" style="max-width:450px;">

        <h2 class="text-center mb-4">Student Login</h2>

        <% if(request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                Registration Successful! Please Login.
            </div>
        <% } %>
        
        <% if(request.getParameter("error") != null) { %>
    <div class="alert alert-danger">
        Invalid Email or Password!
    </div>
<% } %>

         <form action="<%=request.getContextPath()%>/studentLogin"
      method="post">

            <div class="mb-3">
                <label>Email</label>
                <input type="email" name="email"
                       class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password"
                       class="form-control" required>
            </div>

            <button type="submit" class="btn btn-primary w-100">
                Login
            </button>

        </form>

    </div>
</div>

</body>
</html>