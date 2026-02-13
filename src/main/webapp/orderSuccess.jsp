<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="servletProject.DatabaseConnectivity" %>
<%@ include file="userAuthentication.jsp" %>
<!DOCTYPE html>
<html>
<head>
<title>Order Placed</title>
<link rel="stylesheet" href="success.css">
</head>
<body>

<div class="box">
    <h2>Order Placed Successfully 🎉</h2>
    <p>Thank you for shopping with us.</p>

    <a href="products">Continue Shopping</a>
</div>

</body>
</html>
