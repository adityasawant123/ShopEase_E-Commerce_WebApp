package servletProject;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import servletProject.Product;

@WebServlet("/placeOrder")
public class OrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = (String) session.getAttribute("currentUser");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Product buyNow = (Product) session.getAttribute("buyNowProduct");
        boolean isBuyNow = (buyNow != null);

        String fullname = (String) session.getAttribute("fullname");
        String address  = (String) session.getAttribute("address");
        String payment  = "CARD";

        if (fullname == null || address == null) {
            response.sendRedirect("checkout.jsp");
            return;
        }

        Connection con = null;

        try {
            con = DatabaseConnectivity.getConnection();
            con.setAutoCommit(false); // 🔥 TRANSACTION START

            double totalAmount = 0;

            /* --------------------------------------------------
               1️⃣ CALCULATE TOTAL
            -------------------------------------------------- */
            if (isBuyNow) {
                totalAmount = buyNow.getPrice();
            } else {
                String totalSql =
                    "SELECT SUM(p.price * c.quantity) AS total " +
                    "FROM cart c JOIN products p ON c.product_id = p.id " +
                    "WHERE c.username=?";

                PreparedStatement totalPs = con.prepareStatement(totalSql);
                totalPs.setString(1, username);
                ResultSet totalRs = totalPs.executeQuery();

                if (totalRs.next()) {
                    totalAmount = totalRs.getDouble("total");
                }
            }

            if (totalAmount <= 0) {
                response.sendRedirect("cart.jsp");
                return;
            }

            /* --------------------------------------------------
               2️⃣ INSERT INTO ORDERS
            -------------------------------------------------- */
            String orderSql =
                "INSERT INTO orders (username, fullname, address, payment_method, total_amount) " +
                "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement psOrder =
                con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);

            psOrder.setString(1, username);
            psOrder.setString(2, fullname);
            psOrder.setString(3, address);
            psOrder.setString(4, payment);
            psOrder.setDouble(5, totalAmount);
            psOrder.executeUpdate();

            ResultSet rs = psOrder.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            /* --------------------------------------------------
               3️⃣ INSERT ORDER ITEMS
            -------------------------------------------------- */
            String itemSql =
                "INSERT INTO order_items (order_id, product_id, product_name, quantity, price) " +
                "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement psItem = con.prepareStatement(itemSql);

            if (isBuyNow) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, buyNow.getId());
                psItem.setString(3, buyNow.getName());
                psItem.setInt(4, 1);
                psItem.setDouble(5, buyNow.getPrice());
                psItem.executeUpdate();

                session.removeAttribute("buyNowProduct");

            } else {
                String cartSql =
                    "SELECT c.product_id, c.quantity, p.name, p.price " +
                    "FROM cart c JOIN products p ON c.product_id = p.id " +
                    "WHERE c.username=?";

                PreparedStatement cartPs = con.prepareStatement(cartSql);
                cartPs.setString(1, username);
                ResultSet cartRs = cartPs.executeQuery();

                while (cartRs.next()) {
                    psItem.setInt(1, orderId);
                    psItem.setInt(2, cartRs.getInt("product_id"));
                    psItem.setString(3, cartRs.getString("name"));
                    psItem.setInt(4, cartRs.getInt("quantity"));
                    psItem.setBigDecimal(5, cartRs.getBigDecimal("price"));
                    psItem.addBatch();
                }
                psItem.executeBatch();

                // Clear cart ONLY for cart checkout
                String clearSql = "DELETE FROM cart WHERE username=?";
                PreparedStatement clearPs = con.prepareStatement(clearSql);
                clearPs.setString(1, username);
                clearPs.executeUpdate();
            }

            /* --------------------------------------------------
               4️⃣ COMMIT
            -------------------------------------------------- */
            con.commit();

            session.removeAttribute("fullname");
            session.removeAttribute("address");

            response.sendRedirect("orderSuccess.jsp?orderId=" + orderId);

        } catch (Exception e) {
            try {
                if (con != null) con.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            response.sendRedirect("paymentFailed.jsp");

        } finally {
            try {
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
