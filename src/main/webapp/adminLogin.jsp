<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin Login</title>
<link rel="stylesheet" type="text/css" href="login.css">
</head>
<body>
<nav>
<h2>Admin Login</h2>
</nav>

<div class="form-container">

<form action="adminLogin" method="post">
    <input type="text" name="username" placeholder="Admin Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <input type="submit" value="Login">
</form>

<p>${error}</p>
</div>
</body>
</html>
