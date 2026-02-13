<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(120deg, #eef2ff, #f8f9ff);
    }

    .dashboard-container {
        width: 70%;
        margin: 60px auto;
        padding: 30px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    .grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 25px;
    }

    .card {
        height: 120px;
        border-radius: 10px;
        background: #4a6cf7;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        font-weight: bold;
        text-decoration: none;
        transition: transform 0.2s, box-shadow 0.2s;
    }

    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 18px rgba(0,0,0,0.25);
        background: #3b57d6;
    }

    .logout {
        background: #e74c3c;
    }

    .logout:hover {
        background: #c0392b;
    }
</style>
</head>

<body>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<div class="dashboard-container">
    <h2>Admin Dashboard</h2>

    <div class="grid">
        <a href="orders.jsp" class="card">Orders</a>
        <a href="products.jsp" class="card">Products</a>
        <a href="users.jsp" class="card">Users</a>
        <a href="admin/logout" class="card logout">Logout</a>
    </div>
</div>

</body>
</html>
