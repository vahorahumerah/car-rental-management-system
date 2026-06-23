<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CarList.aspx.cs"
    Inherits="CarRentSystem.CarList" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Car List</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body>
<form id="form1" runat="server">

    <div class="container mt-4">

        <!-- Filters -->
        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control mb-2" TextMode="Date"></asp:TextBox>
        <asp:TextBox ID="txtTime" runat="server" CssClass="form-control mb-2" TextMode="Time"></asp:TextBox>

        <div class="search-box mb-3">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search car or brand..."></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary w-100 mt-2"
                        Text="Search" OnClick="btnSearch_Click" />
        </div>
                <asp:Button ID="btnBack" runat="server" Text="Back"  CssClass="btn btn-primary w-100 mt-2" OnClick="btnBack_Click" />


        <h4>Available Cars</h4>
        <div class="row">

            <asp:Repeater ID="rptCars" runat="server">
                <ItemTemplate>

                    <div class="col-md-4 mb-4">
                        <div class="card">

                            <!-- Correct Field Name -->
                            <img src='<%# Eval("CarPic") %>' class="card-img-top" style="height:180px; object-fit:cover;" />

                            <div class="card-body">
                                <h5><%# Eval("CarName") %></h5>
                                <p>Brand: <%# Eval("Brand") %></p>
                                <p><b>₹ <%# Eval("PricePerKm") %> / KM</b></p>

                                <a class="btn btn-success w-100"
                                   href="Booking.aspx?CarID=<%# Eval("CarID") %>">
                                    Book Now
                                </a>
                            </div>

                        </div>
                    </div>

                </ItemTemplate>
            </asp:Repeater>

        </div>

    </div>

</form>
</body>
</html>
