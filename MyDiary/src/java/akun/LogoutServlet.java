package akun;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LogoutServlet", urlPatterns = {"/LogoutServlet"})
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Ambil Sesi saat ini
        HttpSession session = request.getSession();
        
        // 2. Hancurkan / Hapus Sesi (Log Out)
        session.invalidate();
        
        // 3. Tendang kembali ke halaman Login
        response.sendRedirect("login.jsp");
    }
}