<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issued Books</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    padding: 25px;
}
h2 {
    color: #102b4e;
}
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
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
a {
    display: inline-block;
    margin-bottom: 20px;
    color: #102b4e;
}
</style>
</head>

<body>

<h2>Issued Books</h2>

<a href="<%=request.getContextPath()%>/admin/dashboard.jsp">
    Back to Dashboard
</a>

<table>
<tr>
    <th>Request ID</th>
    <th>Student Name</th>
    <th>Book Title</th>
    <th>Issue Date</th>
    <th>Return Date</th>
    <th>Status</th>
</tr>

<%
String sql = "SELECT br.request_id, s.name, b.title, "
           + "br.request_date, br.return_date, br.status "
           + "FROM book_requests br "
           + "JOIN students s ON br.student_id=s.student_id "
           + "JOIN books b ON br.book_id=b.book_id "
           + "WHERE br.status='Issued' "
           + "ORDER BY br.request_id DESC";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(sql);
     ResultSet rs = ps.executeQuery()) {

    boolean found = false;

    while (rs.next()) {
        found = true;
%>

<tr>
    <td><%=rs.getInt("request_id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("request_date")%></td>
    <td><%=rs.getString("return_date")%></td>
    <td><%=rs.getString("status")%></td>
</tr>

<%
    }

    if (!found) {
%>
<tr>
    <td colspan="6">No Issued Books Found</td>
</tr>
<%
    }

} catch (Exception e) {
    out.println("Error: " + e.getMessage());
    e.printStackTrace();
}
%>

</table>

</body>
</html>