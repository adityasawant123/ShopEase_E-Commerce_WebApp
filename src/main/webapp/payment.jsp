<!DOCTYPE html>
<html>
<head>
    <title>Payment</title>
    <style>
        .payment-box {
            width: 350px;
            margin: 50px auto;
            padding: 25px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            font-family: Arial;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            padding: 12px;
            background: #28a745;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background: #218838;
        }
    </style>
</head>
<body>

<div class="payment-box">
    <h2>Payment Details</h2>
    
    <% if (request.getAttribute("error") != null) { %>
        <p style="color:red; text-align:center; font-weight:bold;">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="ProcessPayment" method="post">

   

    <label>Card Number</label>
    <input type="text" name="cardNumber" required maxlength="16">

    <label>Expiry Month</label>
    <select name="expMonth">
        <% for(int i=1; i<=12; i++) { %>
            <option value="<%=i%>"><%=i%></option>
        <% } %>
    </select>

    <label>Expiry Year</label>
    <select name="expYear">
        <% for(int i=2025; i<=2035; i++) { %>
            <option value="<%=i%>"><%=i%></option>
        <% } %>
    </select>

    <label>CVV</label>
    <input type="password" name="cvv" required maxlength="3">

 
    <input type="hidden" name="payment" value="CARD">

    <button type="submit">Pay Now</button>
</form>

</div>

</body>
</html>
