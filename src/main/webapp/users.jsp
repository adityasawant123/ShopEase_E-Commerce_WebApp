<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,servletProject.DatabaseConnectivity" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Users</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(120deg, #eef2ff, #f8f9ff);
    }

    .container {
        width: 60%;
        margin: 60px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #4a6cf7;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #eef2ff;
    }

    .no-users {
        text-align: center;
        color: #777;
        margin-top: 20px;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Users</h2>

    <table>
        <tr>
            <th>Username</th>
        </tr>

        <%
            ResultSet rs = DatabaseConnectivity.getConnection()
                .prepareStatement("SELECT username FROM userss")
                .executeQuery();

            boolean hasData = false;
            while (rs.next()) {
                hasData = true;
        %>
        <tr>
            <td><%= rs.getString("username") %></td>
        </tr>
        <% } %>
    </table>

    <%
        if (!hasData) {
    %>
        <p class="no-users">No users found.</p>
    <%
        }
    %>
</div>

</body>
</html>
