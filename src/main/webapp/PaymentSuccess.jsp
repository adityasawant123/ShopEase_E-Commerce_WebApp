<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<title>Payment Successful</title>
<link rel="stylesheet" href="success.css">
</head>
<body>

<div class="box success">
    <h2>Payment Successful ✅</h2>
    <p>Your payment was completed successfully.</p>

    <form action="placeOrder" method="post">
        <button type="submit">Place Order</button>
    </form>
</div>

</body>
</html>
