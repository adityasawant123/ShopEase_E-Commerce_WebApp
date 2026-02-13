package servletProject;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/updateOrder")
public class UpdateOrderStatusServlet extends HttpServlet {
 protected void doPost(HttpServletRequest r,HttpServletResponse s)
 throws IOException {
    try(Connection con=DatabaseConnectivity.getConnection()){
        PreparedStatement ps=con.prepareStatement(
            "UPDATE orders SET status=? WHERE id=?");
        ps.setString(1,r.getParameter("status"));
        ps.setInt(2,Integer.parseInt(r.getParameter("orderId")));
        ps.executeUpdate();
    }catch(Exception e){e.printStackTrace();}
    s.sendRedirect(r.getContextPath() +"/orders.jsp");
 }
}

