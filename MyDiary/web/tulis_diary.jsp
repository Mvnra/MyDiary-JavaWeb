<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% if(session.getAttribute("user") == null){ response.sendRedirect("login.jsp"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <title>Tulis Diary Baru</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body { background: #fdfbf7; font-family: 'Quicksand', sans-serif; display: flex; justify-content: center; padding-top: 50px; }
        .box { background: white; width: 600px; padding: 40px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        input, textarea { width: 100%; padding: 15px; margin-bottom: 20px; border: 2px solid #f0ebf8; border-radius: 10px; font-family: 'Quicksand'; box-sizing: border-box; }
        input:focus, textarea:focus { outline: none; border-color: #b39ddb; }
        .btn-simpan { width: 100%; padding: 15px; background: #b39ddb; color: white; border: none; border-radius: 10px; font-weight: bold; cursor: pointer; }
    </style>
</head>
<body>
    <div class="box">
        <h2 style="color: #5e548e; margin-top: 0;">Tulis Cerita</h2>
        <form action="SimpanDiaryServlet" method="post">
            <label>Judul</label>
            <input type="text" name="judul" required>
            
            <label>Isi Cerita</label>
            <textarea name="isi" rows="12" required></textarea>
            
            <button type="submit" class="btn-simpan">SIMPAN</button>
            <a href="dashboard.jsp" style="display: block; text-align: center; margin-top: 15px; text-decoration: none; color: #999;">Batal</a>
        </form>
    </div>
</body>
</html>