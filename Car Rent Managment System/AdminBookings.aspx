<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminBookings.aspx.cs"
    Inherits="CarRentSystem.AdminBookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Bookings</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef3ff; font-family: 'Segoe UI'; }
        .table-box {
            max-width: 1200px;
            margin: 30px auto;
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
        }
        .status-pill {
            padding: 5px 12px;
            border-radius: 15px;
            color: #fff;
            font-size: 13px;
            font-weight: 600;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">
<div class="table-box">

    <h3 class="fw-bold mb-3">
        <i class="bi bi-clipboard-data"></i> All Bookings
    </h3>
<div class="d-flex justify-content-between align-items-center mb-3">
    <asp:Button ID="btnBack" runat="server"
        Text="← Back"
        PostBackUrl="~/AdminHome.aspx"
                    CssClass="btn btn-outline-secondary"
 />

</div>

    <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-hover" DataKeyNames="BookingID" OnRowCommand="gvBookings_RowCommand">
        <Columns>
            <asp:BoundField DataField="BookingID" HeaderText="ID" />
            <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
            <asp:BoundField DataField="CarName" HeaderText="Car" />
            <asp:BoundField DataField="DriverName" HeaderText="Driver" />
            <asp:BoundField DataField="PickupArea" HeaderText="Pickup" />
            <asp:BoundField DataField="DropArea" HeaderText="Drop" />
            <asp:BoundField DataField="PickupDate" HeaderText="Date" />
            <asp:BoundField DataField="PickupTime" HeaderText="Time" />
            <asp:BoundField DataField="Distance" HeaderText="KM" />
            <asp:BoundField DataField="TotalAmount" HeaderText="Total (₹)" />
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <span class="status-pill" style='background:<%# GetColor(Eval("Status").ToString()) %>'>
                    <%# Eval("Status") %>
                    </span>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="btnApprove" runat="server" CommandArgument='<%# Eval("BookingID") %>' CommandName="approve" CssClass="btn btn-success btn-sm" Text="Approve" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="btnComplete" runat="server" CommandArgument='<%# Eval("BookingID") %>' CommandName="complete" CssClass="btn btn-primary btn-sm" Text="Complete" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="btnCancel" runat="server" CommandArgument='<%# Eval("BookingID") %>' CommandName="cancel" CssClass="btn btn-danger btn-sm" Text="Cancel" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>


</div>
</form>

</body> 
</html>