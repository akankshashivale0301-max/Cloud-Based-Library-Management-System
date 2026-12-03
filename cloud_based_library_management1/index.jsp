<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Digital Library Management System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f4f7fb;
        }

        /* Navbar */
        .navbar {
            background-color: #102b4e;
            padding: 15px;
        }

        .navbar-brand {
            color: white;
            font-size: 24px;
            font-weight: bold;
        }

        .navbar-brand:hover {
            color: #ffc107;
        }

        .nav-link {
            color: white !important;
            margin-left: 15px;
        }

        /* Home Banner */
        .hero {
            height: 520px;
            background:
            linear-gradient(rgba(0,0,0,0.60), rgba(0,0,0,0.60)),
            url("https://images.unsplash.com/photo-1507842217343-583bb7270b66")
            center/cover no-repeat;

            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }

        .hero h1 {
            font-size: 48px;
            font-weight: bold;
        }

        .hero p {
            font-size: 20px;
            margin-top: 15px;
        }

        .explore-btn {
            background-color: #ffc107;
            color: #102b4e;
            padding: 12px 30px;
            border-radius: 30px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            margin-top: 15px;
        }

        .explore-btn:hover {
            background-color: white;
        }

        /* About Section */
        .about {
            padding: 55px 20px;
            text-align: center;
        }

        .about h2 {
            color: #102b4e;
            font-weight: bold;
            margin-bottom: 20px;
        }

        /* Feature Cards */
        .feature-card {
            border: none;
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.10);
            height: 100%;
        }

        .feature-card h4 {
            color: #102b4e;
            margin-top: 15px;
        }

        .feature-icon {
            font-size: 45px;
        }

        footer {
            background-color: #102b4e;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }
    </style>
</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg">
    <div class="container">

        <a class="navbar-brand" href="index.jsp">
            📚 Digital Library
        </a>

        <button class="navbar-toggler bg-light" type="button"
        data-bs-toggle="collapse" data-bs-target="#menu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="menu">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#about">About</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#features">Features</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">Login</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="register.jsp">Register</a>
                </li>

            </ul>
        </div>
    </div>
</nav>

<!-- Main Banner -->
<section class="hero">
    <div class="container">

        <h1>Welcome to Digital Library</h1>

        <p>
            Discover Knowledge, Explore Books and Learn Every Day.
        </p>

        <a href="#features" class="explore-btn">
            Explore Library
        </a>

    </div>
</section>

<!-- About Section -->
<section class="about" id="about">

    <div class="container">

        <h2>About Our Library</h2>

        <p>
            Our Cloud-Based Library Management System helps students
            search books, issue books and manage their reading activities
            easily through an online platform.
        </p>

    </div>

</section>

<!-- Features Section -->
<section class="container pb-5" id="features">

    <h2 class="text-center mb-4" style="color:#102b4e;">
        Our Services
    </h2>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card feature-card">
                <div class="feature-icon">📖</div>
                <h4>Books Collection</h4>
                <p>Explore different books and their details.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card">
                <div class="feature-icon">🎓</div>
                <h4>Student Portal</h4>
                <p>Students can access library services online.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card">
                <div class="feature-icon">📚</div>
                <h4>Book Management</h4>
                <p>Manage book issuing and returning records.</p>
            </div>
        </div>

    </div>

</section>

<!-- Footer -->
<footer>
    <p>© 2026 Digital Library Management System</p>
    <p>Learn Today, Lead Tomorrow!</p>
</footer>

<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>