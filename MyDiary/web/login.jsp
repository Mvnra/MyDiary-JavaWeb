<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // --- UPDATE PENTING DI SINI ---
    // Cek apakah user sudah login? Jika ya, langsung lempar ke Dashboard.
    if(session.getAttribute("user") != null){
        response.sendRedirect("dashboard.jsp");
        return;
    }
    // ------------------------------
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Masuk ke Diary-ku</title>
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        * { box-sizing: border-box; font-family: 'Quicksand', sans-serif; }
        
        body {
            background: #fdfbf7; /* Warna Kertas Krem */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background-image: radial-gradient(#e0c3fc 1px, transparent 1px);
            background-size: 20px 20px; /* Efek kertas bintik */
        }

        .container {
            background: white;
            width: 350px;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(166, 161, 236, 0.2);
            text-align: center;
            border: 2px solid #f3e5f5;
        }

        h2 { color: #5e548e; margin-bottom: 5px; }
        p { color: #9f96b8; font-size: 14px; margin-bottom: 30px; }

        .input-group {
            margin-bottom: 20px;
            text-align: left;
        }
        
        label {
            display: block;
            font-size: 12px;
            font-weight: bold;
            color: #5e548e;
            margin-bottom: 5px;
            margin-left: 5px;
        }

        input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #f0ebf8;
            border-radius: 12px;
            font-size: 14px;
            transition: 0.3s;
            background: #fdfbfd;
            color: #555;
        }
        
        input:focus {
            outline: none;
            border-color: #b39ddb;
            background: white;
        }

        .btn-primary {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #b39ddb, #9575cd);
            color: white;
            border: none;
            border-radius: 12px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(179, 157, 219, 0.4);
        }

        .switch-link {
            margin-top: 20px;
            font-size: 12px;
            color: #888;
        }
        .switch-link a {
            color: #7e57c2;
            text-decoration: none;
            font-weight: bold;
        }

        /* Helper untuk menyembunyikan form */
        .hidden { display: none; }
        
        /* Alert Error */
        .alert {
            background: #ffebee;
            color: #c62828;
            padding: 10px;
            border-radius: 10px;
            font-size: 12px;
            margin-bottom: 15px;
            border: 1px solid #ffcdd2;
        }
        .alert-success {
            background: #e8f5e9;
            color: #2e7d32;
            border-color: #c8e6c9;
        }
    </style>
</head>
<body>

    <div class="container">
        
        <% if("gagal".equals(request.getParameter("msg"))) { %>
            <div class="alert"><i class="fas fa-exclamation-circle"></i> Username / Password salah!</div>
        <% } else if("daftar_sukses".equals(request.getParameter("msg"))) { %>
            <div class="alert alert-success"><i class="fas fa-check-circle"></i> Akun berhasil dibuat! Silakan login.</div>
        <% } else if("belum_login".equals(request.getParameter("msg"))) { %>
            <div class="alert"><i class="fas fa-lock"></i> Silakan login terlebih dahulu.</div>
        <% } %>

        <div id="login-box">
            <i class="fas fa-book-open fa-3x" style="color: #b39ddb; margin-bottom: 15px;"></i>
            <h2>My Diary</h2>
            <p>Simpan kenangan, kunci rahasia.</p>

            <form action="ProsesLogin" method="post">
                <div class="input-group">
                    <label>Username</label>
                    <input type="text" name="user" placeholder="Ketik username..." required>
                </div>
                <div class="input-group">
                    <label>Password</label>
                    <input type="password" name="pass" placeholder="Rahasia kamu..." required>
                </div>
                <button type="submit" class="btn-primary">MASUK</button>
            </form>

            <div class="switch-link">
                Belum punya diary? <a href="#" onclick="tukarForm()">Buat Akun Baru</a>
            </div>
        </div>

        <div id="register-box" class="hidden">
            <i class="fas fa-pen-fancy fa-3x" style="color: #90caf9; margin-bottom: 15px;"></i>
            <h2>Buat Akun</h2>
            <p>Mulai menulis ceritamu hari ini.</p>

            <form action="ProsesDaftar" method="post">
                <div class="input-group">
                    <label>Nama Panggilan</label>
                    <input type="text" name="nama" placeholder="Contoh: Nana" required>
                </div>
                <div class="input-group">
                    <label>Username Baru</label>
                    <input type="text" name="user" required>
                </div>
                <div class="input-group">
                    <label>Buat Password</label>
                    <input type="password" name="pass" required>
                </div>
                <button type="submit" class="btn-primary" style="background: linear-gradient(45deg, #90caf9, #64b5f6);">DAFTAR</button>
            </form>

            <div class="switch-link">
                Sudah punya akun? <a href="#" onclick="tukarForm()">Login di sini</a>
            </div>
        </div>

    </div>

    <script>
        function tukarForm() {
            var login = document.getElementById("login-box");
            var reg = document.getElementById("register-box");
            
            if (login.style.display === "none") {
                login.style.display = "block";
                reg.style.display = "none";
            } else {
                login.style.display = "none";
                reg.style.display = "block";
            }
        }
    </script>
</body>
</html>