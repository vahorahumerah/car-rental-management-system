<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="CarRentSystem.Booking" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Book Car - Car Rental System</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef2f7; }

        .book-card {
            background: #fff;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.15);
            margin-top: 40px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="container col-md-6">

    <div class="book-card">

        <h3 class="mb-3">Car Booking</h3>

        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger fw-bold"></asp:Label>

        <!-- Car Name -->
        <div class="mb-3">
            <label class="form-label">Car Name</label>
            <asp:TextBox ID="txtCarName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <!-- Price Per Km -->
        <div class="mb-3">
            <label class="form-label">Price Per Km</label>
            <asp:TextBox ID="txtPricePerKm" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <!-- Pickup Location -->
        <div class="mb-3">
            <label class="form-label">Pickup Location</label>
            <asp:TextBox ID="txtPickup" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <!-- Drop Location -->
        <div class="mb-3">
            <label class="form-label">Drop Location</label>
            <asp:TextBox ID="txtDrop" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">Pickup Date</label>
                <asp:TextBox ID="txtPickupDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>

            <div class="col-md-6 mb-3">
                <label class="form-label">Pickup Time</label>
                <asp:TextBox ID="txtPickupTime" runat="server" CssClass="form-control" TextMode="Time"></asp:TextBox>
            </div>
        </div>

        <!-- Approx Kilometers -->
        <div class="mb-3">
            <label class="form-label">Approx Kilometers</label>
            <asp:TextBox ID="txtKM" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <!-- Total Amount -->
        <div class="mb-3">
            <label class="form-label">Total Amount</label>
            <asp:TextBox ID="txtTotal" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <asp:Button ID="btnCalc" runat="server" Text="Calculate Amount"
            CssClass="btn btn-warning w-100 mb-2" OnClick="btnCalc_Click" />
        <br />
        <asp:Button ID="btnBook" runat="server" Text="Confirm Booking"
            CssClass="btn btn-success w-100" OnClick="btnBook_Click" />
          <br /><br />
        <asp:Button ID="Button1" runat="server" Text="Back to CustomerDashboard"
      CssClass="btn btn-success w-100" postbackurl="~/CarList.aspx" /><br />

    </div>
    
</div>

</form>
</body>
</html>
