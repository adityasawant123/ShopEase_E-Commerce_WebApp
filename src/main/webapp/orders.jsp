<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,servletProject.DatabaseConnectivity" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Orders</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(120deg, #eef2ff, #f8f9ff);
    }

    .container {
        width: 85%;
        margin: 50px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    table th, table td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    table th {
        background-color: #4a6cf7;
        color: white;
        font-weight: bold;
    }

    table tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    table tr:hover {
        background-color: #eef2ff;
    }

    .cancel-btn {
        background-color: #e74c3c;
        color: white;
        border: none;
        padding: 8px 14px;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
    }

    .cancel-btn:hover {
        background-color: #c0392b;
    }

    .status {
        font-weight: bold;
        text-transform: uppercase;
    }

    .status.CANCELLED {
        color: #e74c3c;
    }

    .status.COMPLETED {
        color: #2ecc71;
    }

    .status.PENDING {
        color: #f39c12;
    }
</style>
</head>

<body>

<div class="container">

    <h2>All Orders</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>User</th>
            <th>Total (₹)</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            Connection con = DatabaseConnectivity.getConnection();
            ResultSet rs = con.prepareStatement("SELECT * FROM orders").executeQuery();
            while (rs.next()) {
                String status = rs.getString("status");
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getDouble("total_amount") %></td>
            <td class="status <%= status %>"><%= status %></td>
            <td>
                <form action="${pageContext.request.contextPath}/admin/updateOrder" method="post">
                    <input type="hidden" name="orderId" value="<%= rs.getInt("id") %>">
                    <button class="cancel-btn" name="status" value="CANCELLED">
                        Cancel
                    </button>
                </form>
            </td>
        </tr>
        <% } %>

    </table>

</div>

</body>
</html>
