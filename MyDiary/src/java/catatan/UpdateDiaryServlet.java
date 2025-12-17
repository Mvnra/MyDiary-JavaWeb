package catatan;

import koneksi.KoneksiDB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "UpdateDiaryServlet", urlPatterns = {"/UpdateDiaryServlet"})
public class UpdateDiaryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        String judul = request.getParameter("judul");
        String isi = request.getParameter("isi");
        
        try {
            Connection k = KoneksiDB.getKoneksi();
            
            // Query Update
            String sql = "UPDATE diary SET judul=?, isi_cerita=? WHERE id=?";
            PreparedStatement ps = k.prepareStatement(sql);
            ps.setString(1, judul);
            ps.setString(2, isi);
            ps.setString(3, id);
            
            ps.executeUpdate();
            
            response.sendRedirect("dashboard.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}