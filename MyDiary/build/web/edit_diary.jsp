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
    <title>Edit Diary</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body { background: #fdfbf7; font-family: 'Quicksand', sans-serif; display: flex; justify-content: center; padding-top: 50px; }
        .box { background: white; width: 600px; padding: 40px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        input, textarea { width: 100%; padding: 15px; margin-bottom: 20px; border: 2px solid #f0ebf8; border-radius: 10px; font-family: 'Quicksand'; box-sizing: border-box; }
        .btn-update { width: 100%; padding: 15px; background: #ffa726; color: white; border: none; border-radius: 10px; font-weight: bold; cursor: pointer; }
    </style>
</head>
<body>
    <% if(r.next()){ %>
    <div class="box">
        <h2 style="color: #ffa726; margin-top: 0;">Edit Cerita</h2>
        <form action="UpdateDiaryServlet" method="post">
            <input type="hidden" name="id" value="<%= id %>">
            <label>Judul</label>
            <input type="text" name="judul" value="<%= r.getString("judul") %>" required>
            <label>Isi Cerita</label>
            <textarea name="isi" rows="12" required><%= r.getString("isi_cerita") %></textarea>
            <button type="submit" class="btn-update">UPDATE PERUBAHAN</button>
            <a href="dashboard.jsp" style="display: block; text-align: center; margin-top: 15px; text-decoration: none; color: #999;">Batal</a>
        </form>
    </div>
    <% } %>
</body>
</html>