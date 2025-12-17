<%@page import="java.sql.*, koneksi.KoneksiDB"%>
<%
    // Cek Login
    if(session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String user = (String) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Diary</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: #fdfbf7;
            background-image: radial-gradient(#e0c3fc 1px, transparent 1px);
            background-size: 20px 20px;
            font-family: 'Quicksand', sans-serif;
            padding: 30px;
        }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; }
        .btn-tulis {
            background: linear-gradient(45deg, #b39ddb, #9575cd); color: white; padding: 12px 25px;
            border-radius: 25px; text-decoration: none; font-weight: bold; box-shadow: 0 5px 15px rgba(179, 157, 219, 0.4);
        }
        .btn-logout {
            background: white; color: #ef5350; border: 2px solid #ef5350; padding: 10px 20px;
            border-radius: 25px; text-decoration: none; font-weight: bold; margin-left: 10px;
        }
        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; }
        .card {
            background: white; padding: 25px; border-radius: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05); border: 1px solid #f3e5f5; transition: 0.3s;
        }
        .card:hover { transform: translateY(-5px); border-color: #b39ddb; }
        .judul { font-size: 18px; color: #5e548e; font-weight: bold; margin-bottom: 5px; }
        .tanggal { font-size: 12px; color: #9f96b8; margin-bottom: 15px; display: block; }
        .preview { color: #666; font-size: 14px; line-height: 1.6; margin-bottom: 20px; }
        .aksi a { margin-right: 15px; text-decoration: none; font-weight: bold; font-size: 13px; }
        .edit { color: #ffa726; }
        .hapus { color: #ef5350; }
        .baca { color: #7e57c2; }
    </style>
</head>
<body>
    <div class="header">
        <div>
            <h1 style="color: #5e548e; margin: 0;">Hai, <%= user %>!</h1>
            <p style="color: #9f96b8; margin: 5px 0 0;">Selamat datang kembali.</p>
        </div>
        <div>
            <a href="tulis_diary.jsp" class="btn-tulis"><i class="fas fa-plus"></i> Tulis Baru</a>
            <a href="LogoutServlet" class="btn-logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>

    <div class="grid">
        <%
            try {
                // MENGGUNAKAN KONEKSI YANG BENAR
                Connection k = KoneksiDB.getKoneksi();
                PreparedStatement ps = k.prepareStatement("SELECT * FROM diary WHERE username=? ORDER BY tanggal DESC");
                ps.setString(1, user);
                ResultSet r = ps.executeQuery();
                
                while(r.next()){
                    String isi = r.getString("isi_cerita");
                    if(isi.length() > 100) isi = isi.substring(0, 100) + "...";
        %>
        <div class="card">
            <div class="judul"><%= r.getString("judul") %></div>
            <span class="tanggal"><i class="far fa-clock"></i> <%= r.getString("tanggal") %></span>
            <div class="preview"><%= isi %></div>
            <div class="aksi">
                <a href="baca_diary.jsp?id=<%= r.getString("id") %>" class="baca">BACA</a>
                <a href="edit_diary.jsp?id=<%= r.getString("id") %>" class="edit">EDIT</a>
                <a href="HapusDiaryServlet?id=<%= r.getString("id") %>" class="hapus" onclick="return confirm('Hapus cerita ini?')">HAPUS</a>
            </div>
        </div>
        <%
                }
            } catch(Exception e){ out.print("Error: " + e.getMessage()); }
        %>
    </div>
</body>
</html>