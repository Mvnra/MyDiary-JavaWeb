package catatan; // Pastikan nama paketnya benar

import koneksi.KoneksiDB; // Import koneksi yang benar
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "SimpanDiaryServlet", urlPatterns = {"/SimpanDiaryServlet"})
public class SimpanDiaryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Ambil data dari form tulis_diary.jsp
        HttpSession session = request.getSession();
        String user = (String) session.getAttribute("user");
        String judul = request.getParameter("judul");
        String isi = request.getParameter("isi");
        
        try {
            // Panggil koneksi database
            Connection k = KoneksiDB.getKoneksi();
            
            // Query Simpan
            String sql = "INSERT INTO diary (username, judul, isi_cerita) VALUES (?, ?, ?)";
            PreparedStatement ps = k.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, judul);
            ps.setString(3, isi);
            
            ps.executeUpdate();
            
            // Jika berhasil, kembali ke dashboard
            response.sendRedirect("dashboard.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("Gagal Simpan: " + e.getMessage());
        }
    }
}