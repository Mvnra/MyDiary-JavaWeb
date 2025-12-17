<%@page import="java.sql.*, koneksi.KoneksiDB"%>
<%
    String id = request.getParameter("id");
    
    // MENGGUNAKAN KONEKSI YANG BENAR
    Connection k = KoneksiDB.getKoneksi();
    ResultSet r = k.createStatement().executeQuery("SELECT * FROM diary WHERE id='"+id+"'");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Baca Diary</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body { background: #fdfbf7; font-family: 'Quicksand', sans-serif; padding: 50px; }
        .kertas { background: white; max-width: 800px; margin: 0 auto; padding: 50px; border-radius: 10px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); border-left: 5px solid #b39ddb; }
        .isi { white-space: pre-wrap; line-height: 1.8; font-size: 16px; color: #444; }
    </style>
</head>
<body>
    <% if(r.next()){ %>
    <div class="kertas">
        <h1 style="color: #5e548e;"><%= r.getString("judul") %></h1>
        <p style="color: #aaa; border-bottom: 1px solid #eee; padding-bottom: 20px;"><%= r.getString("tanggal") %></p>
        <div class="isi"><%= r.getString("isi_cerita") %></div>
        <br><br>
        <a href="dashboard.jsp" style="text-decoration: none; color: #b39ddb; font-weight: bold;">Kembali ke Dashboard</a>
    </div>
    <% } %>
</body>
</html>