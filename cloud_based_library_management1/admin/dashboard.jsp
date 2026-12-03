<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>

<%
int totalBooks = 0;
int availableBooks = 0;
int issuedBooks = 0;
int totalStudents = 0;

try (Connection statsCon = DBConnection.getConnection();
     PreparedStatement statsPs = statsCon.prepareStatement(
         "SELECT COUNT(*) AS total, " +
         "SUM(CASE WHEN status='Available' THEN 1 ELSE 0 END) AS available, " +
         "SUM(CASE WHEN status='Issued' THEN 1 ELSE 0 END) AS issued FROM books");
     ResultSet statsRs = statsPs.executeQuery()) {

    if (statsRs.next()) {
        totalBooks = statsRs.getInt("total");
        availableBooks = statsRs.getInt("available");
        issuedBooks = statsRs.getInt("issued");
    }
} catch (Exception e) {
    application.log("Books Statistics Error", e);
}

try (Connection studentCountCon = DBConnection.getConnection();
     PreparedStatement studentCountPs =
         studentCountCon.prepareStatement("SELECT COUNT(*) FROM students");
     ResultSet studentCountRs = studentCountPs.executeQuery()) {

    if (studentCountRs.next()) {
        totalStudents = studentCountRs.getInt(1);
    }
} catch (Exception e) {
    application.log("Student Count Error", e);
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard - Digital Library</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    margin: 0;
    background: #f1f4f9;
    font-family: Arial, sans-serif;
}
.sidebar {
    background: #102b4e;
    min-height: 100vh;
    padding: 25px 15px;
    color: white;
}
.sidebar h3 {
    font-size: 22px;
    margin-bottom: 35px;
}
.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 13px;
    border-radius: 8px;
    margin-bottom: 10px;
}
.sidebar a:hover,
.sidebar a.active {
    background: #ffc107;
    color: #102b4e;
}
.main-content {
    padding: 30px;
}
.topbar {
    background: white;
    padding: 20px;
    border-radius: 12px;
    margin-bottom: 30px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.05);
}
.stat-card {
    border: none;
    border-radius: 14px;
    padding: 23px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.07);
    height: 100%;
}
.stat-card h2 {
    color: #102b4e;
    font-weight: bold;
    margin-top: 10px;
}
.stat-card p {
    color: #777;
    margin: 0;
}
.stat-icon {
    font-size: 35px;
}
.content-card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    margin-top: 30px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.05);
}
.table th {
    background: #102b4e;
    color: white;
}
.action-btn {
    background: #102b4e;
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 7px;
}
.action-btn:hover {
    background: #ffc107;
    color: #102b4e;
}
@media(max-width:767px) {
    .sidebar {
        min-height: auto;
    }
    .main-content {
        padding: 15px;
    }
}
</style>
</head>

<body>

<div class="container-fluid">
<div class="row">

<!-- Sidebar -->
<div class="col-md-3 col-lg-2 sidebar">
    <h3>📚 Digital Library</h3>
    <a href="dashboard.jsp" class="active">🏠 Dashboard</a>
     <a href="managabook.jsp">
    📖 Manage Books
</a>
  <a href="${pageContext.request.contextPath}/admin/manageRequests.jsp">
    📩 Book Requests
</a>
    <a href="#students">🎓 Students</a>
    <a href="#issued">📚 Issued Books</a>
    <a href="#returns">↩ Return Books</a>
    <a href="../index.jsp">🌐 Visit Website</a>
    <a href="../login.jsp">🚪 Logout</a>
</div>

<%
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM books");
ResultSet rs = ps.executeQuery();
%>

<!-- Main Dashboard -->
<div class="col-md-9 col-lg-10 main-content">

<div class="topbar">
    <h3 style="color:#102b4e;">Welcome, Admin! 👋</h3>
    <p class="text-secondary mb-0">Digital Library Management Dashboard</p>
</div>

<!-- Statistics -->
<div class="row g-4">

    <!-- Total Books -->
    <div class="col-sm-6 col-xl-3">
        <div class="card stat-card">
            <div class="stat-icon">📚</div>
            <p>Total Books</p>
            <h2><%=totalBooks%></h2>
        </div>
    </div>

    <!-- Available Books -->
    <div class="col-sm-6 col-xl-3">
        <div class="card stat-card">
            <div class="stat-icon">📖</div>
            <p>Available Books</p>
            <h2><%=availableBooks%></h2>
        </div>
    </div>

    <!-- Issued Books -->
    <div class="col-sm-6 col-xl-3">
        <div class="card stat-card">
            <div class="stat-icon">📕</div>
            <p>Issued Books</p>
            <h2><%=issuedBooks%></h2>
        </div>
    </div>

    <!-- Total Students -->
    <div class="col-sm-6 col-xl-3">
        <div class="card stat-card">
            <div class="stat-icon">🎓</div>
            <p>Total Students</p>
            <h2><%=totalStudents%></h2>
        </div>
    </div>

</div>

<!-- Manage Books -->
<div class="content-card" id="books">
    <h4 style="color:#102b4e;">📚 Manage Books</h4>
    <p class="text-secondary">Manage your library book collection.</p>

    <a href="<%=request.getContextPath()%>/admin/addBook.jsp"
       class="action-btn">+ Add New Book</a>

    <div class="table-responsive mt-4">
        <table class="table table-bordered text-center">
            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Name</th>
                    <th>Author</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
            while(rs.next()) {
            %>
            <tr>
                <td><%=rs.getInt("book_id")%></td>
                <td><%=rs.getString("title")%></td>
                <td><%=rs.getString("author")%></td>
                <td>
                    <span class="badge bg-success">
                        <%=rs.getString("status")%>
                    </span>
                </td>
                <td>
                    <form action="<%=request.getContextPath()%>/admin/editbook.jsp"
                          method="get" class="mb-1">
                        <input type="hidden" name="book_id"
                               value="<%=rs.getInt("book_id")%>">
                        <input type="hidden" name="title"
                               value="<%=rs.getString("title")%>">
                        <input type="hidden" name="author"
                               value="<%=rs.getString("author")%>">
                        <input type="hidden" name="category"
                               value="<%=rs.getString("category")%>">
                        <input type="hidden" name="image"
                               value="<%=rs.getString("image")%>">
                        <button type="submit" class="btn btn-primary btn-sm">Edit</button>
                    </form>

                    <form action="<%=request.getContextPath()%>/deleteBook"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to delete this book?');">
                        <input type="hidden" name="book_id"
                               value="<%=rs.getInt("book_id")%>">
                        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                </td>
            </tr>
            <%
            }
            rs.close();
            ps.close();
            con.close();
            %>
            </tbody>
        </table>
    </div>
</div>

 <!-- Students -->
<div class="content-card" id="students">

    <h4 style="color:#102b4e;">🎓 Student Management</h4>
    <p class="text-secondary">Registered Students List</p>

    <div class="table-responsive mt-3">
        <table class="table table-bordered text-center">

            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Email</th>
                </tr>
            </thead>

            <tbody>
            <%
            try (Connection studentCon = DBConnection.getConnection();
                 PreparedStatement studentPs =
                     studentCon.prepareStatement(
                         "SELECT student_id, name, email FROM students ORDER BY student_id DESC");
                 ResultSet studentRs = studentPs.executeQuery()) {

                while (studentRs.next()) {
            %>
                <tr>
                    <td><%=studentRs.getInt("student_id")%></td>
                    <td><%=studentRs.getString("name")%></td>
                    <td><%=studentRs.getString("email")%></td>
                </tr>
            <%
                }
            } catch (Exception e) {
                application.log("Student Management Error", e);
            }
            %>
            </tbody>

        </table>
    </div>

</div>

<!-- Issued Books -->
<div class="content-card" id="issued">

    <h4 style="color:#102b4e;">📕 Issued Books</h4>
    <p class="text-secondary">Currently Issued Books List</p>

    <div class="table-responsive mt-3">
        <table class="table table-bordered text-center">

            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Student ID</th>
                    <th>Book Name</th>
                    <th>Issue Date</th>
                    <th>Due Date</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
            <%
            try (Connection issuedCon = DBConnection.getConnection();
                 PreparedStatement issuedPs = issuedCon.prepareStatement(
                     "SELECT br.request_id, br.student_id, b.title, " +
                     "br.request_date, br.return_date, br.status " +
                     "FROM book_requests br " +
                     "JOIN books b ON br.book_id=b.book_id " +
                     "WHERE br.status='Issued' " +
                     "ORDER BY br.request_id DESC");
                 ResultSet issuedRs = issuedPs.executeQuery()) {

                while (issuedRs.next()) {
            %>
                <tr>
                    <td><%=issuedRs.getInt("request_id")%></td>
                    <td><%=issuedRs.getInt("student_id")%></td>
                    <td><%=issuedRs.getString("title")%></td>
                    <td><%=issuedRs.getDate("request_date")%></td>
                    <td><%=issuedRs.getDate("return_date")%></td>
                    <td><%=issuedRs.getString("status")%></td>
                </tr>
            <%
                }
            } catch (Exception e) {
                application.log("Issued Books Error", e);
            }
            %>
            </tbody>

        </table>
    </div>

</div>

 <!-- Return Books -->
<div class="content-card" id="returns">

    <h4 style="color:#102b4e;">↩ Return Books</h4>
    <p class="text-secondary">Returned Books History</p>

    <div class="table-responsive mt-3">
        <table class="table table-bordered text-center">

            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Student ID</th>
                    <th>Book Name</th>
                    <th>Return Date</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
            <%
            try (Connection returnCon = DBConnection.getConnection();
                 PreparedStatement returnPs = returnCon.prepareStatement(
                     "SELECT br.request_id, br.student_id, b.title, " +
                     "br.return_date, br.status " +
                     "FROM book_requests br " +
                     "JOIN books b ON br.book_id=b.book_id " +
                     "WHERE br.status='Returned' " +
                     "ORDER BY br.request_id DESC");
                 ResultSet returnRs = returnPs.executeQuery()) {

                while (returnRs.next()) {
            %>
                <tr>
                    <td><%=returnRs.getInt("request_id")%></td>
                    <td><%=returnRs.getInt("student_id")%></td>
                    <td><%=returnRs.getString("title")%></td>
                    <td><%=returnRs.getDate("return_date")%></td>
                    <td><%=returnRs.getString("status")%></td>
                </tr>
            <%
                }
            } catch (Exception e) {
                application.log("Returned Books Error", e);
            }
            %>
            </tbody>

        </table>
    </div>

</div>

</div>
</div>
</div>

</body>
</html>