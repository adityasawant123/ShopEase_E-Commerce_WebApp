package servletProject;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/logout")
public class AdminLogoutServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r,HttpServletResponse s)
 throws IOException {
    r.getSession().invalidate();
    s.sendRedirect("../adminLogin.jsp");
 }
}

