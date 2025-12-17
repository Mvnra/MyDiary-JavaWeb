package catatan;

import koneksi.KoneksiDB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "HapusDiaryServlet", urlPatterns = {"/HapusDiaryServlet"})
public class HapusDiaryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        
        try {
            Connection k = KoneksiDB.getKoneksi();
            
            // Query Hapus
            PreparedStatement ps = k.prepareStatement("DELETE FROM diary WHERE id=?");
            ps.setString(1, id);
            ps.executeUpdate();
            
            response.sendRedirect("dashboard.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}