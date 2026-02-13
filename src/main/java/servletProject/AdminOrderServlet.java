package servletProject;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r,HttpServletResponse s)
 throws IOException,ServletException {
    r.getRequestDispatcher("orders.jsp").forward(r,s);
 }
}
