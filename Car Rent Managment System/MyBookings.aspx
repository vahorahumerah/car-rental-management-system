<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs"
    Inherits="CarRentSystem.MyBookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Bookings - Car Rental</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f2f6ff;
            font-family: 'Segoe UI', sans-serif;
        }

        .booking-card {
            background: #fff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
            transition: .3s;
        }

        .booking-card:hover {
            transform: translateY(-5px);
        }

        .car-img {
            width: 100%;
            height: 160px;
            object-fit: cover;
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 8px;
            color: white;
            font-weight: 600;
        }
    </style>
</head>
<body>

<form id="form1" runat="server">

    <div class="container mt-4">
        <h3 class="fw-bold mb-4">My Bookings</h3>
         <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" CssClass="btn btn-secondary" />

            <ItemTemplate>                   

        <asp:Repeater ID="rptBookings" runat="server">
            <ItemTemplate>                    


                <div class="booking-card mb-4 p-3 row">

                    <!-- Car Image -->
                    <div class="col-md-4">
                        <img src="<%# Eval("Photo") %>" class="car-img" />
                    </div>

                    <!-- Booking Details -->
                    <div class="col-md-8">

                        <h5 class="fw-bold"><%# Eval("CarName") %> - <%# Eval("Brand") %></h5>

                        <span class="status-badge" 
                              style='background:<%# GetColor(Eval("Status").ToString()) %>'>
                            <%# Eval("Status") %>
                        </span>

                        <hr />

                        <p><b>Pickup Area:</b> <%# Eval("PickupArea") %></p>
                        <p><b>Drop Area:</b> <%# Eval("DropArea") %></p>

                        <p>
                            <b>Date:</b> <%# Eval("PickupDate", "{0:dd MMM yyyy}") %>
                            | <b>Time:</b> <%# Eval("PickupTime") %>
                        </p>

                        <p>
                            <b>Distance:</b> <%# Eval("Distance") %> KM  
                            | <b>Total:</b> ₹ <%# Eval("TotalAmount") %>
                        </p>

                    </div>

                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>

</form>

</body>
</html>
