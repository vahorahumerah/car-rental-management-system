<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AssignedRides.aspx.cs" Inherits="CarRentSystem.AssignedRides" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Assigned Rides - Driver</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef2f7; }

        .driver-card {
            background: #fff;
            padding: 30px;
            margin-top: 30px;
            border-radius: 14px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container col-md-10 driver-card">

    <h3 class="mb-4 text-center">Assigned Rides</h3>

    <asp:Label ID="lblMsg" runat="server" CssClass="text-danger fw-bold"></asp:Label>

    <asp:Repeater ID="rptRides" runat="server" OnItemCommand="rptRides_ItemCommand">
        <HeaderTemplate>
            <table class="table table-striped table-bordered text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Customer</th>
                        <th>Pickup</th>
                        <th>Drop</th>
                        <th>Date</th>
                        <th>KM</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
        </HeaderTemplate>

        <ItemTemplate>
            <tr>
                <td><%# Eval("CustomerName") %></td>
                <td><%# Eval("PickupLocation") %></td>
                <td><%# Eval("DropLocation") %></td>
                <td><%# Eval("PickupDate") %> <%# Eval("PickupTime") %></td>
                <td><%# Eval("KM") %></td>
                <td>₹ <%# Eval("TotalAmount") %></td>

                <td>
                    <span class="badge bg-<%# GetStatusColor(Eval("Status").ToString()) %>">
                        <%# Eval("Status") %>
                    </span>
                </td>

                <td>
                    <asp:Button ID="btnAccept" Text="Accept" runat="server"
                        CssClass="btn btn-info btn-sm"
                        CommandName="Accept"
                        CommandArgument='<%# Eval("BookingID") %>'
                        Visible='<%# Eval("Status").ToString()=="Pending" %>' />

                    <asp:Button ID="btnStart" Text="Start Ride" runat="server"
                        CssClass="btn btn-warning btn-sm"
                        CommandName="Start"
                        CommandArgument='<%# Eval("BookingID") %>'
                        Visible='<%# Eval("Status").ToString()=="Accepted" %>' />

                    <asp:Button ID="btnComplete" Text="Complete Ride" runat="server"
                        CssClass="btn btn-success btn-sm"
                        CommandName="Complete"
                        CommandArgument='<%# Eval("BookingID") %>'
                        Visible='<%# Eval("Status").ToString()=="Started" %>' />
                </td>
            </tr>
        </ItemTemplate>

        <FooterTemplate>
                </tbody>
            </table>
        </FooterTemplate>

    </asp:Repeater>

</div>

</form>

</body>
</html>
