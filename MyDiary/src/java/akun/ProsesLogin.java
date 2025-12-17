package akun; // Pastikan nama paketnya benar

import koneksi.KoneksiDB; // Import koneksi
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "ProsesLogin", urlPatterns = {"/ProsesLogin"})
public class ProsesLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String u = request.getParameter("user");
        String p = request.getParameter("pass");
        
        try {
            Connection k = KoneksiDB.getKoneksi();
            PreparedStatement ps = k.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
            ps.setString(1, u);
            ps.setString(2, p);
            ResultSet r = ps.executeQuery();
            
            if (r.next()) {
                // Login Berhasil
                HttpSession session = request.getSession();
                session.setAttribute("user", r.getString("username")); // Simpan nama user
                
                // --- BAGIAN PENTING YANG DIUBAH ---
                // Dulu: response.sendRedirect("index.jsp");
                // Sekarang ganti jadi:
                response.sendRedirect("dashboard.jsp"); 
                // ----------------------------------
                
            } else {
                // Login Gagal
                response.sendRedirect("login.jsp?msg=gagal");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}