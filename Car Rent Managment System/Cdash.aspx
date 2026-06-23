<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cdash.aspx.cs" Inherits="Car_Rent_Managment_System.Cdash" %>

<!DOCTYPE html>
    <title>Customer Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>

        body {
            background: #eef3ff;
            font-family: 'Segoe UI';
        }

        .glass-nav {
            background: rgba(255,255,255,0.85);
            padding: 12px 25px;
            margin: 15px auto;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.15);
            max-width: 95%;
            backdrop-filter: blur(10px);
        }

        .brand {
            font-size: 1.8rem;
            font-weight: 700;
            color: #005eff !important;
        }

        .dash-card {
            background: white;
            padding: 25px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            transition: 0.3s;
            cursor: pointer;
        }

        .dash-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 14px 28px rgba(0,0,0,0.18);
        }

        .dash-card i {
            font-size: 45px;
            color: #005eff;
        }

        .dash-title {
            margin-top: 12px;
            font-weight: 600;
            font-size: 20px;
        }
    </style>
    <form id="form1" runat="server">

    <!-- NAVBAR -->
        <nav class="navbar navbar-expand-lg glass-nav">
            <a class="navbar-brand brand">CarRental</a>
            <button class="navbar-toggler" data-bs-target="#navMenu" data-bs-toggle="collapse" type="button">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div id="navMenu" class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="CustomerDashboard.aspx">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="CustomerHome.aspx">Cars</a></li>
                    <li class="nav-item"><a class="nav-link" href="MyBookings.aspx">My History</a></li>
                    <li class="nav-item"><a class="nav-link" href="CustomerProfile.aspx">Profile</a></li>
                    <li class="nav-item"><a class="nav-link" href="Feedback.aspx">Feedback</a></li>
                    <li class="nav-item"><a class="nav-link text-danger" href="Logout.aspx">Logout</a></li>
                </ul>
            </div>
        </nav>

    <!-- Dashboard Heading -->
        <div class="container mt-4">
            <h3 class="fw-bold">Welcome,
                <asp:Label ID="lblUser" runat="server"></asp:Label>
            </h3>
            <p class="text-muted">
                Manage your profile, bookings &amp; cars easily.</p>
        </div>

    <!-- Dashboard Cards -->
        <div class="container mt-4">
            <div class="row g-4">

            <!-- Cars -->
                <div class="col-md-4">
                    <div class="dash-card" onclick="window.location='CustomerHome.aspx'">
                        <i class="bi bi-car-front-fill"></i>
                        <div class="dash-title">
                            Available Cars</div>
                    </div>
                </div>

            <!-- History -->
                <div class="col-md-4">
                    <div class="dash-card" onclick="window.location='MyBookings.aspx'">
                        <i class="bi bi-clock-history"></i>
                        <div class="dash-title">
                            My Bookings</div>
                    </div>
                </div>

            <!-- Profile -->
                <div class="col-md-4">
                    <div class="dash-card" onclick="window.location='CustomerProfile.aspx'">
                        <i class="bi bi-person-circle"></i>
                        <div class="dash-title">
                            My Profile</div>
                    </div>
                </div>

            <!-- Feedback -->
                <div class="col-md-4">
                    <div class="dash-card" onclick="window.location='Feedback.aspx'">
                        <i class="bi bi-chat-dots-fill"></i>
                        <div class="dash-title">
                            Feedback</div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</html>
<html>
<body>

</body>
</html>
