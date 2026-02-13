package servletProject;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req,HttpServletResponse res)
							throws IOException,ServletException {

    if("admin".equals(req.getParameter("username")) &&
       "admin123".equals(req.getParameter("password"))){

        req.getSession().setAttribute("admin","ADMIN");
        res.sendRedirect("dashboard.jsp");
    } else {
        req.setAttribute("error","Invalid Admin");
        req.getRequestDispatcher("adminLogin.jsp").forward(req,res);
    }
 }
}
