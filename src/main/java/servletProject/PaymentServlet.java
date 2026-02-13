package servletProject;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
@WebServlet("/ProcessPayment")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cardNumber = request.getParameter("cardNumber");
        int expMonth = Integer.parseInt(request.getParameter("expMonth"));
        int expYear = Integer.parseInt(request.getParameter("expYear"));
        int cvv = Integer.parseInt(request.getParameter("cvv"));

        try (Connection con = DatabaseConnectivity.getConnection()) {

            String sql = "SELECT * FROM payment_cards WHERE card_number=? AND expiry_month=? AND expiry_year=? AND cvv=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, cardNumber);
            ps.setInt(2, expMonth);
            ps.setInt(3, expYear);
            ps.setInt(4, cvv);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
             
                RequestDispatcher rd = request.getRequestDispatcher("PaymentSuccess.jsp");
                rd.forward(request, response);
            } else {
                request.setAttribute("error", "Payment Failed! Invalid Card Details.");
                request.getRequestDispatcher("payment.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
