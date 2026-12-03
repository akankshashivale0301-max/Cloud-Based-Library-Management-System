<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
java.util.List<java.util.Map<String, Object>> issuedBooks =
    (java.util.List<java.util.Map<String, Object>>)
    request.getAttribute("issuedBooks");

java.util.List<java.util.Map<String, Object>> books =
    (java.util.List<java.util.Map<String, Object>>)
    request.getAttribute("books");

if (session.getAttribute("studentId") == null) {
    response.sendRedirect(request.getContextPath() + "/student/login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    margin: 0;
    background: #f1f4f9;
    font-family: Arial, sans-serif;
}

.navbar {
    background: #102b4e;
    padding: 15px;
}

.navbar-brand {
    color: white;
    font-size: 22px;
    font-weight: bold;
    text-decoration: none;
}

.nav-link {
    color: white !important;
}

.welcome {
    background: linear-gradient(120deg, #102b4e, #2874a6);
    color: white;
    padding: 40px;
    border-radius: 15px;
    margin-top: 30px;
}

.stat-card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    text-align: center;
    box-shadow: 0 3px 15px rgba(0,0,0,0.08);
    height: 100%;
}

.stat-card h2 {
    color: #102b4e;
    font-weight: bold;
}

.section-title {
    color: #102b4e;
    font-weight: bold;
}

.book-card {
    background: white;
    border-radius: 13px;
    overflow: hidden;
    box-shadow: 0 3px 15px rgba(0,0,0,0.08);
    height: 100%;
    transition: 0.3s;
}

.book-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 7px 20px rgba(0,0,0,0.15);
}

.book-card img {
    width: 100%;
    height: 280px;
    object-fit: contain;
    background: #f8f9fa;
    padding: 12px;
}

.book-info {
    padding: 18px;
}

.book-info h5 {
    color: #102b4e;
    font-weight: bold;
    min-height: 48px;
}

.book-btn {
    background: #102b4e;
    color: white;
    border: none;
    padding: 9px 18px;
    border-radius: 7px;
}

.book-btn:hover {
    background: #ffc107;
    color: #102b4e;
}

footer {
    background: #102b4e;
    color: white;
    text-align: center;
    padding: 20px;
    margin-top: 40px;
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container">

        <a class="navbar-brand"
           href="<%=request.getContextPath()%>/index.jsp">
            📚 Digital Library
        </a>

        <div class="ms-auto d-flex align-items-center gap-3">

            <a class="nav-link"
               href="<%=request.getContextPath()%>/index.jsp">
                Home
            </a>

            <!-- Logout Button -->
            <a href="<%=request.getContextPath()%>/LogoutServlet"
               class="btn btn-danger">
                Logout
            </a>

        </div>
    </div>
</nav>

<div class="container">

<!-- Request Message -->
<%
String requestMessage =
    (String) session.getAttribute("requestMessage");

if (requestMessage != null) {
%>
<div class="alert alert-info mt-3">
    <%= requestMessage %>
</div>
<%
session.removeAttribute("requestMessage");
}
%>

<!-- Welcome -->
<div class="welcome">
    <h2>
        Welcome, <%= session.getAttribute("studentName") %>! 👋
    </h2>
    <p>Explore books, gain knowledge and enjoy reading.</p>
</div>

<!-- Statistics -->
<div class="row g-4 mt-3">

    <div class="col-md-4">
        <div class="stat-card">
            <h1>📚</h1>
            <h2>
                <%= request.getAttribute("availableBooks") != null
                ? request.getAttribute("availableBooks") : 0 %>
            </h2>
            <p>Available Books</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card">
            <h1>📖</h1>
            <h2>
                <%= issuedBooks != null ? issuedBooks.size() : 0 %>
            </h2>
            <p>My Issued Books</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card">
            <h1>↩</h1>
            <h2>
                <%= request.getAttribute("returnedBooks") != null
                ? request.getAttribute("returnedBooks") : 0 %>
            </h2>
            <p>Books Returned</p>
        </div>
    </div>

</div>

<!-- Search Books -->
<div class="mt-5">
    <h3 class="section-title">Search Your Favourite Books</h3>

    <form action="<%=request.getContextPath()%>/searchBooks"
          method="get" class="mb-4">

        <input type="text"
               name="keyword"
               class="form-control"
               placeholder="Search books..."
               required>

        <button type="submit" class="btn btn-primary mt-2">
            Search
        </button>

    </form>
</div>

<!-- Available Books -->
<div class="mt-5" id="books">

    <h3 class="section-title mb-4">
        Popular Books Collection 📚
    </h3>

    <%
    Boolean searchPerformed =
        (Boolean) request.getAttribute("searchPerformed");

    if (Boolean.TRUE.equals(searchPerformed)) {
    %>
        <p>
            Search Results Count:
            <%= books != null ? books.size() : 0 %>
        </p>
    <%
    }
    %>

    <div class="row g-4">

    <%
    if (books != null && !books.isEmpty()) {

        for (java.util.Map<String, Object> book : books) {

            Object imageValue = book.get("image");

            String imagePath =
                (imageValue != null &&
                 !imageValue.toString().trim().isEmpty())
                ? imageValue.toString().trim()
                : "https://placehold.co/400x560?text=Book+Cover";
    %>

        <div class="col-md-4">

            <div class="book-card">

                <img
                    src="<%= imagePath %>"
                    alt="<%= book.get("title") %> Book Cover"
                    onerror="this.onerror=null;this.src='https://placehold.co/400x560?text=Book+Cover';">

                <div class="book-info">

                    <h5><%= book.get("title") %></h5>

                    <p>
                        <strong>Author:</strong>
                        <%= book.get("author") %>
                    </p>

                    <%
                    if (book.get("category") != null) {
                    %>
                    <p>
                        <strong>Category:</strong>
                        <%= book.get("category") %>
                    </p>
                    <%
                    }
                    %>

                    <form action="<%=request.getContextPath()%>/BookRequestServlet"
                          method="post">

                        <input type="hidden"
                               name="book_id"
                               value="<%= book.get("book_id") %>">

                        <button type="submit" class="book-btn">
                            Request Book
                        </button>

                    </form>

                </div>
            </div>

        </div>

    <%
        }

    } else {
    %>

        <div class="col-12">
            <div class="alert alert-info">
                No matching books found. Try another keyword.
            </div>
        </div>

    <%
    }
    %>

    </div>
</div>

<!-- My Book Requests -->
<div class="mt-4">
    <a href="<%=request.getContextPath()%>/MyBookRequestServlet"
       class="btn btn-primary">
        📚 My Book Requests
    </a>
</div>

<!-- My Issued Books -->
<div class="mt-5 mb-5">

    <h3 class="section-title">My Issued Books</h3>

    <div class="table-responsive mt-3">

        <table class="table table-bordered text-center bg-white">

            <thead class="table-dark">
                <tr>
                    <th>Book Name</th>
                    <th>Issue Date</th>
                    <th>Return Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

            <%
            if (issuedBooks != null && !issuedBooks.isEmpty()) {

                for (java.util.Map<String, Object> book : issuedBooks) {
            %>

                <tr>

                    <td><%= book.get("title") %></td>

                    <td>
                        <%= book.get("issue_date") != null
                            ? book.get("issue_date")
                            : "Not Available" %>
                    </td>

                    <td>
                        <%= book.get("return_date") != null
                            ? book.get("return_date")
                            : "Not Available" %>
                    </td>

                    <td>
                        <span class="badge bg-success">Issued</span>
                    </td>

                    <td>

                        <form action="<%=request.getContextPath()%>/ReturnBookServlet"
                              method="post">

                            <input type="hidden"
                                   name="request_id"
                                   value="<%=book.get("request_id")%>">

                            <button type="submit"
                                    class="btn btn-danger btn-sm"
                                    onclick="return confirm('Return this book?')">
                                Return Book
                            </button>

                        </form>

                    </td>

                </tr>

            <%
                }

            } else {
            %>

                <tr>
                    <td colspan="5">No Issued Books Found</td>
                </tr>

            <%
            }
            %>

            </tbody>

        </table>

    </div>
</div>

</div>

<!-- Footer -->
<footer>
    <p>© 2026 Digital Library Management System</p>
    <p>Learn Today, Lead Tomorrow!</p>
</footer>

</body>
</html>