package akun;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import koneksi.KoneksiDB;

@WebServlet(name = "ProsesDaftar", urlPatterns = {"/ProsesDaftar"})
public class ProsesDaftar extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String nama = request.getParameter("nama");
        String user = request.getParameter("user");
        String pass = request.getParameter("pass");
        
        try {
            Connection k = KoneksiDB.getKoneksi();
            // Simpan User Baru
            PreparedStatement ps = k.prepareStatement("INSERT INTO users (nama_lengkap, username, password) VALUES (?,?,?)");
            ps.setString(1, nama);
            ps.setString(2, user);
            ps.setString(3, pass);
            
            ps.executeUpdate();
            
            // Sukses daftar, lempar ke login
            response.sendRedirect("login.jsp?msg=daftar_sukses");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?msg=error");
        }
    }
}