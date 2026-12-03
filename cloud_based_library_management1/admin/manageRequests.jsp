<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Book Requests</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f1f4f9;
    padding: 30px;
}

h2 {
    color: #102b4e;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    margin-top: 25px;
}

th, td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background: #102b4e;
    color: white;
}

.approve {
    background: green;
    color: white;
    padding: 7px 12px;
    border: none;
    cursor: pointer;
}

.reject {
    background: red;
    color: white;
    padding: 7px 12px;
    border: none;
    cursor: pointer;
}

.issue {
    background: #087bce;
    color: white;
    padding: 7px 12px;
    border: none;
    cursor: pointer;
}
</style>
</head>

<body>

<h2>Manage Book Requests 📚</h2>

<a href="dashboard.jsp">← Back to Dashboard</a>

<table>

<tr>
    <th>Request ID</th>
    <th>Student Name</th>
    <th>Book Name</th>
    <th>Request Date</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
String sql =
    "SELECT br.request_id, s.name, b.title, " +
    "br.request_date, br.status " +
    "FROM book_requests br " +
    "JOIN students s ON br.student_id=s.student_id " +
    "JOIN books b ON br.book_id=b.book_id " +
    "ORDER BY br.request_id DESC";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(sql);
     ResultSet rs = ps.executeQuery()) {

    while(rs.next()) {

        String currentStatus = rs.getString("status");
%>

<tr>
    <td><%=rs.getInt("request_id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getTimestamp("request_date")%></td>
    <td><%=currentStatus%></td>

    <td>

        <% if ("Pending".equalsIgnoreCase(currentStatus)) { %>

        <form action="<%=request.getContextPath()%>/UpdateBookRequestServlet"
              method="post" style="display:inline;">

            <input type="hidden" name="request_id"
                   value="<%=rs.getInt("request_id")%>">

            <input type="hidden" name="action" value="Approve">

            <button type="submit" class="approve">Approve</button>
        </form>

        <form action="<%=request.getContextPath()%>/UpdateBookRequestServlet"
              method="post" style="display:inline;">

            <input type="hidden" name="request_id"
                   value="<%=rs.getInt("request_id")%>">

            <input type="hidden" name="action" value="Reject">

            <button type="submit" class="reject">Reject</button>
        </form>

        <% } else if ("Approved".equalsIgnoreCase(currentStatus)) { %>

        <form action="<%=request.getContextPath()%>/IssueBookServlet"
              method="post">

            <input type="hidden" name="request_id"
                   value="<%=rs.getInt("request_id")%>">

            <button type="submit" class="issue">
                Issue Book
            </button>
        </form>

        <% } else { %>

            No Action

        <% } %>

    </td>
</tr>

<%
    }

} catch(Exception e) {
    out.println("<tr><td colspan='6'>Error: "
        + e.getMessage() + "</td></tr>");
}
%>

</table>

</body>
</html>