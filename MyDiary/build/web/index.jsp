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
    <title>Diary-ku</title>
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

        /* NAVBAR */
        .navbar {
            background: white;
            padding: 15px 10%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .brand { font-weight: bold; font-size: 20px; color: #5e548e; }
        .user-info { display: flex; align-items: center; gap: 15px; }
        .btn-logout {
            text-decoration: none;
            color: #c62828;
            font-weight: bold;
            font-size: 14px;
            border: 1px solid #ffcdd2;
            padding: 5px 15px;
            border-radius: 20px;
            transition: 0.3s;
        }
        .btn-logout:hover { background: #ffebee; }

        /* CONTAINER UTAMA */
        .container {
            width: 90%;
            max-width: 700px; /* Lebih ramping supaya fokus */
            margin: 30px auto;
        }

        /* CARD TULIS (Form) */
        .write-card {
            background: white;
            padding: 25px;
            border-radius: 20px;
            box-shadow: 0 5px 15px rgba(166, 161, 236, 0.1);
            border: 2px solid #f3e5f5;
            margin-bottom: 40px;
        }
        .form-header { margin-bottom: 15px; color: #5e548e; font-weight: bold; }
        
        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 2px solid #f0ebf8;
            border-radius: 12px;
            margin-bottom: 15px;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }
        input:focus, textarea:focus, select:focus { border-color: #b39ddb; }

        .btn-save {
            background: linear-gradient(45deg, #b39ddb, #9575cd);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: 0.3s;
        }
        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 5px 10px rgba(179, 157, 219, 0.4); }

        /* RECENT LIST (Tampilan Baru) */
        .recent-label {
            font-weight: bold;
            color: #5e548e;
            margin-bottom: 15px;
            border-bottom: 2px solid #f0ebf8;
            padding-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .mini-card {
            background: white;
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border: 1px solid #f8f9fa;
            transition: 0.2s;
            cursor: default;
        }
        .mini-card:hover {
            border-color: #b39ddb;
            transform: translateX(5px);
        }
        
        .mini-info { display: flex; align-items: center; gap: 15px; }
        .mini-mood { font-size: 24px; width: 30px; text-align: center; }
        
        .mini-text { display: flex; flex-direction: column; }
        .mini-title { font-weight: bold; color: #444; font-size: 15px; }
        .mini-date { font-size: 12px; color: #999; }

        .action-icon {
            color: #e57373;
            opacity: 0.3;
            transition: 0.2s;
        }
        .mini-card:hover .action-icon { opacity: 1; }

    </style>
</head>
<body>

    <nav class="navbar">
        <div class="brand"><i class="fas fa-book-open me-2"></i>My Diary</div>
        <div class="user-info">
            <span>Halo, <b><%= session.getAttribute("nama") %></b></span>
            <a href="LogoutServlet" class="btn-logout">Keluar</a>
        </div>
    </nav>

    <div class="container">

        <div class="write-card">
            <div class="form-header">
                <i class="fas fa-pen-fancy me-2"></i> Tulis Cerita Baru
            </div>
            
            <form action="SimpanNoteServlet" method="post">
                <div class="row">
                    <div style="margin-bottom: 10px;">
                        <label style="font-size: 12px; color: #5e548e; font-weight: bold;">Tanggal:</label>
                        <input type="date" name="tgl_manual" required>
                    </div>

                    <select name="mood" required>
                        <option value="" disabled selected>Pilih Mood...</option>
                        <option value="Happy">😊 Senang</option>
                        <option value="Sad">😢 Sedih</option>
                        <option value="Angry">😡 Marah</option>
                        <option value="Calm">😌 Tenang</option>
                    </select>

                    <input type="text" name="judul" placeholder="Judul Singkat..." required>
                    <textarea name="isi" rows="4" placeholder="Ceritakan harimu..." required></textarea>
                    
                    <button type="submit" class="btn-save">SIMPAN</button>
                </div>
            </form>
        </div>

        <div class="recent-label">
            <span><i class="fas fa-history me-2"></i> 5 Entri Terakhir</span>
            <small style="font-size: 11px; font-weight: normal; color: #999;">Hanya Judul & Tanggal</small>
        </div>

        <%
            String idUser = (String) session.getAttribute("id_user");
            
            if(idUser != null) {
                Connection k = KoneksiDB.getKoneksi();
                
                // QUERY LIMIT 5: Hanya ambil 5 data terbaru
                PreparedStatement ps = k.prepareStatement("SELECT * FROM notes WHERE user_id = ? ORDER BY tanggal DESC LIMIT 5");
                ps.setString(1, idUser);
                ResultSet r = ps.executeQuery();
                
                boolean adaData = false;
                while(r.next()){
                    adaData = true;
                    String mood = r.getString("mood");
                    String emote = "😐";
                    if("Happy".equals(mood)) emote = "😊";
                    else if("Sad".equals(mood)) emote = "😢";
                    else if("Angry".equals(mood)) emote = "😡";
                    else if("Calm".equals(mood)) emote = "😌";
        %>

        <div class="mini-card">
            <div class="mini-info">
                <div class="mini-mood"><%= emote %></div>
                <div class="mini-text">
                    <span class="mini-title"><%= r.getString("judul") %></span>
                    <span class="mini-date"><i class="far fa-calendar-alt me-1"></i> <%= r.getString("tanggal").substring(0, 16) %></span>
                </div>
            </div>
            
            <a href="HapusNoteServlet?id=<%= r.getString("id") %>" class="action-icon" onclick="return confirm('Hapus entri ini?')" title="Hapus">
                <i class="fas fa-trash-alt"></i>
            </a>
        </div>

        <% 
                } // Tutup While
                
                if(!adaData) {
        %>
            <div class="text-center p-4 text-muted" style="font-size: 14px;">
                <i>Belum ada catatan. Ayo mulai menulis!</i>
            </div>
        <%
                }
            } // Tutup If idUser
        %>
        
        <div style="text-align: center; margin-top: 20px;">
            <a href="riwayat.jsp" style="text-decoration: none; color: #5e548e; font-weight: bold; font-size: 14px; border: 1px solid #d1c4e9; padding: 10px 25px; border-radius: 50px; background: white; display: inline-block; transition: 0.3s;">
                Lihat Selengkapnya <i class="fas fa-arrow-right ms-2"></i>
            </a>
        </div>

    </div> </body>
</html>