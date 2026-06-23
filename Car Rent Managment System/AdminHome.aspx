<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="CarRentSystem.AdminHome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard</title>

    <!-- BOOTSTRAP & ICONS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- PREMIUM UI CSS -->
    <style>

        body {
            background: #f2f6ff;
            font-family: 'Segoe UI', sans-serif;
        }

        /* Premium Glass Navbar */
        .glass-nav {
            backdrop-filter: blur(12px);
            background: rgba(255, 255, 255, .75) !important;
            border-radius: 18px;
            margin: 20px auto;
            padding: 8px 25px;
            max-width: 95%;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
        }

        .brand-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #005bff !important;
        }

        .nav-a {
            font-weight: 600;
            padding: 10px 18px !important;
            border-radius: 12px;
            color: #333 !important;
            transition: 0.3s;
        }

        .nav-a:hover {
            background: #e7efff;
            color: #005bff !important;
            transform: translateY(-2px);
        }

        /* Dashboard Cards */
        .admin-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 16px;
            width: 220px;
            text-align: center;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            transition: 0.3s;
            cursor: pointer;
        }

        .admin-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 22px rgba(0,0,0,0.18);
        }

        .admin-card i {
            font-size: 45px;
            color: #006aff;
            margin-bottom: 10px;
        }

        .admin-header {
            text-align: center;
            margin-top: 15px;
            font-size: 28px;
            font-weight: 700;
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

                    <li class="nav-item">
                        <a class="nav-link nav-a" href="Home.aspx">Home</a>
                    </li>


                    <li class="nav-item">
                        <a class="nav-link nav-a" href="RatingList.aspx">Ratings</a>
                    </li>

                    <li class="nav-item">
                        <asp:HyperLink ID="lnkDashboard" runat="server" CssClass="nav-link nav-a">Dashboard</asp:HyperLink>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link nav-a" href="Logout.aspx">Logout</a>
                    </li>

                </ul>
            </div>

        </div>
    </nav>

    <!-- PAGE HEADER -->
    <h2 class="admin-header">Admin Dashboard</h2>
    <p class="welcome">Welcome, <asp:Label ID="lblAdmin" runat="server"></asp:Label></p>

    <!-- CENTERED DASHBOARD CARDS -->
    <div class="container mt-4">

        <div class="d-flex justify-content-center flex-wrap gap-4">

            <!-- Manage Users -->
            <a href="ManageUsers.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-people-fill"></i>
                    <h5>Manage Users</h5>
                </div>
            </a>

            <!-- Manage Drivers -->
            <a href="AdminAddDriver.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-person-vcard-fill"></i>
                    <h5>Manage Drivers</h5>
                </div>
            </a>

            <!-- Manage Cars -->
            <a href="AdminCarManagement.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-car-front-fill"></i>
                    <h5>Manage Cars</h5>
                </div>
            </a>

            <!-- Manage Bookings -->
            <a href="AdminBookings.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-journal-bookmark-fill"></i>
                    <h5>Manage Bookings</h5>
                </div>
            </a>

            <!-- Financial Reports -->
            <a href="AdminReports.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-bar-chart-fill"></i>
                    <h5>Financial Reports</h5>
                </div>
            </a>

            <!-- ALL Feedback -->
            <a href="AdminFeedback.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-chat-left-text-fill"></i>
                    <h5>All Feedback</h5>
                </div>
            </a>

<%--            <!-- ALL Ratings -->
            <a href="RatingList.aspx" class="text-decoration-none text-dark">
                <div class="admin-card">
                    <i class="bi bi-star-fill"></i>
                    <h5>All Ratings</h5>
                </div>
            </a>--%>

        </div>
    </div>

</form>

</body>
</html>
