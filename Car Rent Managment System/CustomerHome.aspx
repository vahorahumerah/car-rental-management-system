<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerHome.aspx.cs"
    Inherits="CarRentSystem.CustomerHome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet" />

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

        .car-card {
            background: white;
            border-radius: 16px;
            padding: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.12);
            transition: 0.3s;
        }

        .car-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.18);
        }

        .car-img {
            height: 160px;
            width: 100%;
            object-fit: cover;
            border-radius: 12px;
        }

        .price {
            font-size: 18px;
            font-weight: 700;
            color: #005eff;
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
    <a class="nav-link nav-a" href="MyBookings.aspx">MyBookings</a>
</li>
                   </li>
 <li class="nav-item"><a class="nav-link" href="CustomerProfile.aspx">Profile</a></li>

                   <li class="nav-item">
                       <a class="nav-link nav-a" href="About.aspx">About</a>
                   </li>

                   <li class="nav-item">
                       <a class="nav-link nav-a" href="Contact.aspx">Contact</a>
                   </li>
                    <li class="nav-item"><a class="nav-link" href="Feedback.aspx">Feedback</a></li>

                   <li class="nav-item">
                       <a class="nav-link nav-a" href="Ratings.aspx">Ratings</a>
                   </li>

                   <li class="nav-item">
                       <asp:HyperLink ID="HyperLink1" runat="server" CssClass="nav-link nav-a">Dashboard</asp:HyperLink>
                   </li>

                   <li class="nav-item">
                       <a class="nav-link nav-a" href="Logout.aspx">Logout</a>
                   </li>

               </ul>
           </div>

       </div>
   </nav>
   <!-- END NAVBAR -->

    <!-- Welcome -->
    <div class="container mt-4">
        <h3 class="fw-bold">Welcome, <asp:Label ID="lblUser" runat="server"></asp:Label></h3>
        <p class="text-muted">Choose your best ride!</p>
    </div>

    <!-- Cars List -->
    <div class="container mt-3">
        <div class="row g-4">
            <asp:Repeater ID="rptCars" runat="server">
                <ItemTemplate>

                    <div class="col-md-4">
                        <div class="car-card">

                            <img src='<%# Eval("CarPic") %>' class="car-img" />

                            <h5 class="mt-2"><%# Eval("CarName") %> - <%# Eval("Model") %></h5>
                            <p class="text-muted"><%# Eval("Brand") %> | <%# Eval("FuelType") %> | <%# Eval("Seats") %> Seats</p>

                            <p class="price">₹ <%# Eval("PricePerKm") %> / km</p>

                            <a class="btn btn-primary w-100 mt-2" href='Booking.aspx?CarID=<%# Eval("CarID") %>'>
                                Book Now
                            </a>
                        </div>
                    </div>

                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- Hidden dashboard link required in CS -->
    <asp:HyperLink ID="lnkDashboard" runat="server" Visible="false" />

</form>

</body>
</html>
