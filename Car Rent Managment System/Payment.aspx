<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="CarRentSystem.PaymentPage" %>
<!DOCTYPE html>
<html>
<head runat="server"><title>Payments</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form runat="server" class="container mt-4">
        <h3>Payments</h3>
        <asp:GridView ID="gvBookings" runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="gvBookings_RowCommand">
            <Columns>
                <asp:BoundField DataField="BookingID" HeaderText="BookingID" />
                <asp:BoundField DataField="CarName" HeaderText="Car" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:ButtonField ButtonType="Button" CommandName="Pay" Text="Pay" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>