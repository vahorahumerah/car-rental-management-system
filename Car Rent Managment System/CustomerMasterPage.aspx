<%@ Master Language="C#" AutoEventWireup="true" CodeBehind="CustomerMasterPage.master.cs" Inherits="CarRentSystem.CustomerMasterPage" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Panel</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background:#f4f6ff;font-family:Segoe UI; }
        .glass-nav{
            background:rgba(255,255,255,0.8);
            backdrop-filter:blur(10px);
            padding:12px 25px;
            border-radius:15px;
            box-shadow:0 4px 15px rgba(0,0,0,0.1);
            margin:10px auto;
            max-width:96%;
        }
        .nav-link{font-weight:600;color:#333 !important;}
        .nav-link:hover{color:#0057ff !important;}
        .brand{font-size:1.8rem;font-weight:700;color:#0057ff !important;}
    </style>
</head>

<body>

<form runat="server">

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg glass-nav">
        <a class="navbar-brand brand" href="CustomerHome.aspx">
            <i class="bi bi-car-front-fill"></i> CarRental
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navCollapse">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a href="CustomerHome.aspx" class="nav-link">Dashboard</a>
                </li>

                <li class="nav-item">
                    <a href="MyBookings.aspx" class="nav-link">My History</a>
                </li>

                <li class="nav-item">
                    <a href="CustomerProfile.aspx" class="nav-link">My Profile</a>
                </li>

                <li class="nav-item">
                    <a href="Support.aspx" class="nav-link">Support</a>
                </li>

                <li class="nav-item">
                    <a href="Logout.aspx" class="nav-link text-danger">Logout</a>
                </li>

            </ul>
        </div>
    </nav>


    <!-- CONTENT PLACEHOLDER -->
    <div class="container mt-4">
        <asp:ContentPlaceHolder ID="MainContent" runat="server" />
    </div>

</form>

</body>
</html>
