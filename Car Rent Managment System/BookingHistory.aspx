<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookingHistory.aspx.cs"
    Inherits="CarRentSystem.BookingHistory" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Bookings</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef3ff; font-family: 'Segoe UI'; }

        .booking-card {
            background: white;
            border-radius: 15px;
            padding: 18px;
            margin-bottom: 22px;
            box-shadow: 0 5px 20px rgba(0,0,0,.12);
        }

        .car-img {
            width: 100%;
            height: 160px;
            object-fit: cover;
            border-radius: 12px;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: bold;
            color: white;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="container mt-4">
        <h3 class="fw-bold mb-4">My Bookings</h3>
         <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" CssClass="btn btn-secondary" />

        <asp:Repeater ID="rptBookings" runat="server">
            <ItemTemplate>

                <div class="booking-card">
                    <div class="row">

                        <div class="col-md-3">
                            <img src='<%# Eval("CarPic") %>' class="car-img" />
                        </div>

                        <div class="col-md-6">
                            <h5 class="fw-bold"><%# Eval("CarName") %></h5>
                            <p class="text-muted">Brand: <%# Eval("Brand") %></p>

                            <p><b>Pickup:</b> <%# Eval("PickupArea") %></p>
                            <p><b>Drop:</b> <%# Eval("DropArea") %></p>
                            <p><b>Date:</b> <%# Eval("PickupDate","{0:dd-MM-yyyy}") %></p>
                            <p><b>Time:</b> <%# Eval("PickupTime") %></p>
                            <p><b>KM:</b> <%# Eval("Distance") %></p>
                            <p class="text-primary fw-bold">
                                Total: ₹ <%# Eval("TotalAmount") %>
                            </p>
                        </div>

                        <div class="col-md-3 text-end">
                            <span class="status-badge"
                                style='background:<%# GetColor(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>

                    </div>
                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>

</form>
</body>
</html>
