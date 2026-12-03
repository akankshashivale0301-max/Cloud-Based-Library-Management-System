<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Add New Book</title>
<style>
body {
    font-family: Arial;
    background: #f2f5fa;
    padding: 40px;
}
.container {
    width: 450px;
    margin: auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ccc;
}
input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    box-sizing: border-box;
}
button {
    background: #102b55;
    color: white;
    padding: 12px;
    border: none;
    width: 100%;
    cursor: pointer;
}
</style>
</head>
<body>

<div class="container">
<h2>Add New Book 📚</h2>

<form action="<%=request.getContextPath()%>/addBook" method="post">

<label>Book Name</label>
<input type="text" name="title" required>

<label>Author Name</label>
<input type="text" name="author" required>

<label>Category</label>
<input type="text" name="category" required>

<label>Book Image URL (Optional)</label>
<input type="text" name="image">

<button type="submit">Add Book</button>

</form>
</div>
</body>
</html>