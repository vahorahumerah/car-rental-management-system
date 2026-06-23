<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DriverHome.aspx.cs" Inherits="CarRentSystem.DriverHome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Driver Dashboard</title>

    <!-- BOOTSTRAP -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: linear-gradient(135deg,#96c8ff,#e8f0ff,#fff);
            font-family: 'Segoe UI', sans-serif;
        }

        /* NAVBAR GLASS */
        .glass-nav {
            backdrop-filter: blur(12px);
            background: rgba(255,255,255,0.75) !important;
            border-radius: 18px;
            margin: 20px auto;
            padding: 8px 25px;
            max-width: 95%;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
        }

        .brand-title {
            font-size: 1.6rem;
            font-weight: 700;
            color: #1967ff !important;
        }

        .nav-a {
            font-weight: 600;
            padding: 10px 18px !important;
            border-radius: 12px;
            color: #333 !important;
            transition: 0.3s;
        }
        .nav-a:hover {
            background: #e8f0ff;
            color: #005bff !important;
            transform: translateY(-2px);
        }

        /* CARD */
        .driver-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            transition: 0.3s;
            cursor: pointer;
            width: 230px;
        }
        .driver-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 22px rgba(0,0,0,0.18);
        }
        .driver-card i {
            font-size: 45px;
            color: #006aff;
            margin-bottom: 10px;
        }

        /* CENTER ROW */
        .center-box {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 30px;
            margin-top: 40px;
        }

        .header {
            text-align: center;
            font-size: 30px;
            font-weight: 700;
            margin-top: 20px;
        }

        .welcome {
            text-align: center;
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }
    </style>

</head>

<body>
<form id="form1" runat="server">

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-light shadow-sm glass-nav">
        <div class="container">

            <a class="navbar-brand fw-bold brand-title" href="Home.aspx">
                <i class="bi bi-car-front-fill"></i> CarRental
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navMenu">

                <ul class="navbar-nav ms-auto">

                    <li class="nav-item"><a class="nav-link nav-a" href="Home.aspx">Home</a></li>
                    <li class="nav-item"><a class="nav-link nav-a" href="About.aspx">About</a></li>
                    <li class="nav-item"><a class="nav-link nav-a" href="Contact.aspx">Contact</a></li>
                    <li class="nav-item"><a class="nav-link nav-a" href="Ratings.aspx">Ratings</a></li>

                    <li class="nav-item">
                        <asp:HyperLink ID="lnkDashboard" runat="server" CssClass="nav-link nav-a">Dashboard</asp:HyperLink>
                    </li>

                    <li class="nav-item"><a class="nav-link nav-a" href="Logout.aspx">Logout</a></li>

                </ul>
            </div>

        </div>
    </nav>

    <!-- HEADER -->
    <h2 class="header">Driver Dashboard</h2>
    <p class="welcome">Welcome, <asp:Label ID="lblDriver" runat="server"></asp:Label></p>

    <!-- CENTERED CARDS -->
    <div class="center-box">

        <!-- Assigned Rides -->
        <a href="AssignedRides.aspx" style="text-decoration:none; color:black;">
            <div class="driver-card">
                <i class="bi bi-list-check"></i>
                <h5>Assigned Rides</h5>
            </div>
        </a>

        <!-- My Profile -->
        <a href="DriverProfile.aspx" style="text-decoration:none; color:black;">
            <div class="driver-card">
                <i class="bi bi-person-circle"></i>
                <h5>My Profile</h5>
            </div>
        </a>
     
    </div>
    </div>

</form>
</body>
</html>
