<%@ page import="java.sql.*" %>
<%@ page import="servletProject.DatabaseConnectivity" %>
<%@ page import="servletProject.Product" %>
<%@ include file="userAuthentication.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link rel="stylesheet" type="text/css" href="Checkout1.css">
</head>
<body>

<nav>
    <div class="nav-left">
        <a href="products" class="nav-btn">Products</a>
    </div>
    <div class="nav-center">
        <a href="cart.jsp" class="nav-btn">Cart</a>
    </div>
    <div class="nav-right">
        <a href="logout.jsp" class="nav-btn logout">Logout</a>
    </div>
</nav>

<h2 class="page-title">Checkout</h2>

<%
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

Product buyNow = (Product) session.getAttribute("buyNowProduct");
boolean isBuyNow = (buyNow != null);
double total = 0;
%>

<div class="checkout-container">

<form action="saveCheckout" method="post">

    <!-- SHIPPING -->
    <div class="section">
        <h3>Shipping Details</h3>

        <input type="text" name="fullname"
               placeholder="Full Name"
               required>

        <textarea name="address"
                  placeholder="Full Address"
                  rows="4"
                  required></textarea>
    </div>

    <!-- ORDER SUMMARY -->
    <div class="section">
        <h3>Order Summary</h3>

        <table>
            <tr>
                <th>Product</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Subtotal</th>
            </tr>

<%-- ================= BUY NOW ================= --%>
<% if (isBuyNow) { 
       total = buyNow.getPrice();
%>
            <tr>
                <td><%= buyNow.getName() %></td>
                <td><%= buyNow.getPrice() %></td>
                <td>1</td>
                <td><%= buyNow.getPrice() %></td>
            </tr>

<%-- ================= CART ================= --%>
<% } else { 

    try (Connection con = DatabaseConnectivity.getConnection()) {

        String sql =
            "SELECT p.name, p.price, c.quantity " +
            "FROM cart c JOIN products p ON c.product_id = p.id " +
            "WHERE c.username=?";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, user);
        ResultSet rs = ps.executeQuery();

        if (!rs.isBeforeFirst()) {
%>
            <tr>
                <td colspan="4" style="text-align:center;">
                    Cart is empty
                </td>
            </tr>
<%
        } else {
            while (rs.next()) {
                double price = rs.getDouble("price");
                int qty = rs.getInt("quantity");
                double subtotal = price * qty;
                total += subtotal;
%>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= price %></td>
                <td><%= qty %></td>
                <td><%= subtotal %></td>
            </tr>
<%
            }
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
} %>

            <tr class="total-row">
                <td colspan="3"><b>Total</b></td>
                <td><b><%= total %></b></td>
            </tr>
        </table>
    </div>

    <!-- ACTION -->
    <div class="action">
        <button type="submit">Proceed to Payment</button>
    </div>

</form>
</div>

</body>
</html>
