<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DriverRides.aspx.cs"
    Inherits="Car_Rent_Managment_System.DriverRides" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Driver Rides</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef3ff; font-family: 'Segoe UI'; }
        .ride-card { background: white; padding: 20px; border-radius: 15px; margin-bottom: 20px; box-shadow: 0 6px 18px rgba(0,0,0,.15); }
        .car-img { width: 100%; height: 150px; object-fit: cover; border-radius: 12px; }
        .status-badge { color: white; padding: 5px 12px; border-radius: 10px; font-weight: bold; }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="container mt-4">

        <h3 class="fw-bold mb-4">My Assigned Rides</h3>

        <asp:Repeater ID="rptRides" runat="server" OnItemCommand="rptRides_ItemCommand">
            <ItemTemplate>

                <div class="ride-card">
                    <div class="row">

                        <div class="col-md-3">
                            <img src='<%# Eval("CarPic") %>' class="car-img" />
                        </div>

                        <div class="col-md-6">
                            <h5 class="fw-bold"><%# Eval("CarName") %></h5>
                            <p class="text-muted">Brand: <%# Eval("Brand") %></p>
                            <p><b>Pickup:</b> <%# Eval("PickupArea") %></p>
                            <p><b>Drop:</b> <%# Eval("DropArea") %></p>
                            <p><b>Date:</b> <%# Eval("PickupDate", "{0:dd-MM-yyyy}") %></p>
                            <p><b>Time:</b> <%# Eval("PickupTime") %></p>
                            <p><b>Total:</b> ₹ <%# Eval("TotalAmount") %></p>
                        </div>

                        <div class="col-md-3 text-end">

                            <span class="status-badge"
                                style='background:<%# Eval("Status").ToString() == "Confirmed" ? "orange" :
                                                             Eval("Status").ToString() == "Accepted" ? "blue" :
                                                             Eval("Status").ToString() == "Completed" ? "green" :
                                                             "gray" %>'>
                                <%# Eval("Status") %>
                            </span>
                            <br /><br />

                            <asp:Button ID="btnAccept" runat="server" Text="Accept Ride"
                                CssClass="btn btn-primary mb-2 w-100"
                                CommandName="accept"
                                CommandArgument='<%# Eval("BookingID") %>'
                                Visible='<%# Eval("Status").ToString()=="Confirmed" %>' />

                            <asp:Button ID="btnComplete" runat="server" Text="Complete Ride"
                                CssClass="btn btn-success w-100"
                                CommandName="complete"
                                CommandArgument='<%# Eval("BookingID") %>'
                                Visible='<%# Eval("Status").ToString()=="Accepted" %>' />

                        </div>

                    </div>
                </div>

            </ItemTemplate>
        </asp:Repeater>

    </div>
</form>
</body>
</html>
