<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>



<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>

<!DOCTYPE html>
<html>

 <head>
 <meta charset="UTF-8">
    <title>Manage Books</title>
    <style>
        body {
            font-family: Arial;
            background: #f2f5fa;
            padding: 30px;
        }
        h2 {
            color: #102b55;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background: #102b55;
            color: white;
        }
        a {
            color: #102b55;
        }
    </style>
</head>
<body>

<h2>Manage Books 📚</h2>

<a href="dashboard.jsp">← Back to Dashboard</a>
 <form method="get" action="managabook.jsp">
    <input type="text" name="search"
           placeholder="Search by book name, author or category">

    <button type="submit">Search</button>

    <a href="managabook.jsp">Show All Books</a>
</form>

<br>

<br><br>

<table>
    <tr>
        <th>Book ID</th>
        <th>Book Name</th>
        <th>Author</th>
        <th>Category</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

<%
String search = request.getParameter("search");

try {
    Connection con = DBConnection.getConnection();

    PreparedStatement ps;

    if (search != null && !search.trim().isEmpty()) {

        ps = con.prepareStatement(
            "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? OR category LIKE ? ORDER BY book_id DESC"
        );

        String value = "%" + search.trim() + "%";

        ps.setString(1, value);
        ps.setString(2, value);
        ps.setString(3, value);

    } else {

        ps = con.prepareStatement(
            "SELECT * FROM books ORDER BY book_id DESC"
        );
    }

    ResultSet rs = ps.executeQuery();

   

    while(rs.next()) {
%>
    <tr>
    <td><%= rs.getInt("book_id") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("author") %></td>
    <td><%= rs.getString("category") %></td>
    <td><%= rs.getString("status") %></td>

 <td>
    <a href="editbook.jsp?id=<%= rs.getInt("book_id") %>">
        Edit
    </a>

    <form action="<%=request.getContextPath()%>/deleteBook"
          method="post"
          onsubmit="return confirm('Are you sure you want to delete this book?');">

        <input type="hidden" name="book_id"
               value="<%= rs.getInt("book_id") %>">

        <button type="submit">Delete</button>
    </form>
</td>
</tr>
  <%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</table>

</body>
</html>