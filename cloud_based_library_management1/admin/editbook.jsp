<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.library.util.DBConnection" %>

<%
String id = request.getParameter("book_id");

if (id == null || !id.matches("\\d+")) {
    response.sendRedirect("managebook.jsp");
    return;
}

try (
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM books WHERE book_id=?"
    )
) {
    ps.setInt(1, Integer.parseInt(id));

    try (ResultSet rs = ps.executeQuery()) {
        if (!rs.next()) {
            out.println("Book not found!");
            return;
        }
        String bookImage = rs.getString("image");
        if (bookImage == null) bookImage = "";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book Details</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 30px 15px;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #e3f2fd, #f5f7fa);
    min-height: 100vh;
}

.container {
    max-width: 650px;
    margin: 30px auto;
}

.card {
    background: white;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.10);
}

h2 {
    text-align: center;
    color: #174a7e;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 30px;
}

label {
    display: block;
    font-weight: bold;
    color: #333;
    margin-bottom: 8px;
}

input {
    width: 100%;
    padding: 13px;
    margin-bottom: 20px;
    border: 1px solid #ccd6e0;
    border-radius: 8px;
    font-size: 15px;
    outline: none;
}

input:focus {
    border-color: #2476c5;
    box-shadow: 0 0 5px rgba(36,118,197,0.2);
}

.preview {
    text-align: center;
    margin-bottom: 20px;
}

.preview img {
    width: 120px;
    height: 150px;
    object-fit: contain;
    border-radius: 8px;
    border: 1px solid #ddd;
    padding: 5px;
}

.buttons {
    display: flex;
    gap: 12px;
    margin-top: 10px;
}

button, .cancel {
    flex: 1;
    padding: 13px;
    text-align: center;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    text-decoration: none;
}

button {
    background: #1769aa;
    color: white;
}

button:hover {
    background: #104d80;
}

.cancel {
    background: #e8edf2;
    color: #333;
}

.cancel:hover {
    background: #d5dce4;
}

@media(max-width: 500px) {
    .card {
        padding: 22px;
    }
}
</style>
</head>

<body>

<div class="container">
<div class="card">

<h2>✏️ Edit Book Details</h2>
<p class="subtitle">Update your library book information</p>

<form action="<%=request.getContextPath()%>/editBook"
      method="post">

    <input type="hidden" name="book_id"
           value="<%=rs.getInt("book_id")%>">

    <label>Book Title</label>
    <input type="text" name="title"
           value="<%=rs.getString("title")%>" required>

    <label>Author Name</label>
    <input type="text" name="author"
           value="<%=rs.getString("author")%>" required>

    <label>Category</label>
    <input type="text" name="category"
           value="<%=rs.getString("category")%>" required>

    <label>Book Image URL</label>
    <input type="text" name="image" id="imageUrl"
           value="<%=bookImage%>"
           oninput="previewImage()">

    <div class="preview">
        <img id="bookPreview"
             src="<%=bookImage%>"
             alt="Book Cover"
             onerror="this.style.display='none'"
             onload="this.style.display='inline-block'">
    </div>

    <div class="buttons">
        <button type="submit">Update Book</button>
        <a href="managebook.jsp" class="cancel">Cancel</a>
    </div>

</form>

</div>
</div>

<script>
function previewImage() {
    var url = document.getElementById("imageUrl").value;
    var img = document.getElementById("bookPreview");

    img.style.display = "none";

    if (url.trim() !== "") {
        img.src = url;
    }
}
</script>

</body>
</html>

<%
    }
} catch (Exception e) {
    application.log("Edit Book Error", e);
    out.println("Unable to load book details. Please check server logs.");
}
%>