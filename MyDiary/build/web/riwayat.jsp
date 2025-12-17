<%@page import="java.sql.*"%>
<%@page import="koneksi.KoneksiDB"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("status") == null){
        response.sendRedirect("login.jsp?msg=belum_login");
        return;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Semua Riwayat - Diary-ku</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        * { box-sizing: border-box; font-family: 'Quicksand', sans-serif; }
        
        body {
            background-color: #fdfbf7;
            background-image: radial-gradient(#e0c3fc 1px, transparent 1px);
            background-size: 20px 20px;
            margin: 0;
            padding-bottom: 50px;
        }

        /* HEADER SEDERHANA */
        .header {
            background: white;
            padding: 20px 10%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .title-page { font-weight: bold; font-size: 18px; color: #5e548e; }
        
        .btn-back {
            text-decoration: none;
            color: #555;
            font-weight: bold;
            font-size: 14px;
            padding: 8px 20px;
            border-radius: 20px;
            background: #f0f0f0;
            transition: 0.3s;
        }
        .btn-back:hover { background: #e0e0e0; }

        .container {
            width: 90%;
            max-width: 800px;
            margin: 30px auto;
        }

        /* CARD NOTE (TAMPILAN PENUH) */
        .note-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.03);
            border-left: 5px solid #b39ddb;
            transition: transform 0.2s;
        }
        .note-card:hover { transform: translateY(-3px); }
        
        .note-header { display: flex; justify-content: space-between; margin-bottom: 15px; border-bottom: 1px solid #f0f0f0; padding-bottom: 10px; }
        .note-date { font-size: 13px; color: #888; display: flex; align-items: center; gap: 5px; }
        .note-mood { font-size: 24px; }
        
        .note-title { font-weight: bold; font-size: 20px; color: #444; margin-bottom: 10px; }
        .note-content { color: #666; font-size: 15px; line-height: 1.7; white-space: pre-wrap; }
        
        .note-footer { margin-top: 20px; text-align: right; border-top: 1px solid #f9f9f9; padding-top: 10px; }
        .btn-del { color: #e57373; text-decoration: none; font-size: 13px; font-weight: bold; }
        .btn-del:hover { text-decoration: underline; }

        /* MOOD COLORS */
        .Happy { border-left-color: #ffeb3b; }
        .Sad { border-left-color: #90caf9; }
        .Angry { border-left-color: #ef5350; }
        .Calm { border-left-color: #a5d6a7; }
    </style>
</head>
<body>

    <div class="header">
        <div class="title-page"><i class="fas fa-book me-2"></i> Arsip Jurnal</div>
        <a href="index.jsp" class="btn-back"><i class="fas fa-arrow-left me-2"></i> Kembali</a>
    </div>

    <div class="container">
        
        <%
            String idUser = (String) session.getAttribute("id_user");
            if(idUser != null) {
                Connection k = KoneksiDB.getKoneksi();
                
                // QUERY TANPA LIMIT (Ambil Semua Data)
                PreparedStatement ps = k.prepareStatement("SELECT * FROM notes WHERE user_id = ? ORDER BY tanggal DESC");
                ps.setString(1, idUser);
                ResultSet r = ps.executeQuery();
                
                boolean ada = false;
                while(r.next()){
                    ada = true;
                    String mood = r.getString("mood");
                    String emote = "😐";
                    if("Happy".equals(mood)) emote = "😊";
                    else if("Sad".equals(mood)) emote = "😢";
                    else if("Angry".equals(mood)) emote = "😡";
                    else if("Calm".equals(mood)) emote = "😌";
        %>

        <div class="note-card <%= mood %>">
            <div class="note-header">
                <span class="note-date">
                    <i class="far fa-calendar-alt"></i> <%= r.getString("tanggal") %>
                </span>
                <span class="note-mood" title="<%= mood %>"><%= emote %></span>
            </div>
            
            <div class="note-title"><%= r.getString("judul") %></div>
            <div class="note-content"><%= r.getString("isi") %></div>
            
            <div class="note-footer">
                <a href="HapusNoteServlet?id=<%= r.getString("id") %>" class="btn-del" onclick="return confirm('Yakin ingin menghapus kenangan ini selamanya?')">
                    <i class="fas fa-trash-alt me-1"></i> Hapus Entri
                </a>
            </div>
        </div>

        <% 
                } 
                if(!ada) {
        %>
            <div style="text-center; color: #999; margin-top: 50px;">
                Belum ada arsip jurnal apapun.
            </div>
        <%
                }
            }
        %>
        
    </div>

</body>
</html>