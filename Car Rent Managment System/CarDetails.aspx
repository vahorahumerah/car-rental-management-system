<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CarDetails.aspx.cs" Inherits="Car_Rent_Managment_System.CarDetails" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Car Management - Admin Panel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: url('Images/carbg2.jpg') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI';
        }
        .card {
            background: rgba(255,255,255,0.93);
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            padding: 25px;
            margin-top: 40px;
        }
        .btn-custom {
            width: 120px;
            font-weight: 600;
        }
        .table {
            margin-top: 25px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="AdminHome.aspx">🚗 Car Rent System</a>
                <div class="ms-auto text-white">
                    Welcome, <asp:Label ID="lblAdminName" runat="server" Font-Bold="True"></asp:Label>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger ms-3" OnClick="btnLogout_Click" />
                </div>
            </div>
        </nav>

        <div class="container">
            <div class="card">
                <h3 class="text-center text-primary mb-4">Manage Car Details</h3>

                <asp:Label ID="lblMessage" runat="server" CssClass="fw-bold d-block text-center mb-3"></asp:Label>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Car Name</label>
                        <asp:TextBox ID="txtCarName" runat="server" CssClass="form-control" placeholder="Car Name"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label>Model</label>
                        <asp:TextBox ID="txtModel" runat="server" CssClass="form-control" placeholder="Model"></asp:TextBox>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Brand</label>
                        <asp:TextBox ID="txtBrand" runat="server" CssClass="form-control" placeholder="Brand"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label>Color</label>
                        <asp:TextBox ID="txtColor" runat="server" CssClass="form-control" placeholder="Color"></asp:TextBox>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Price</label>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="Price"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="City"></asp:TextBox>
                    </div>
                </div>

                <div class="text-center mb-3">
                    <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-success btn-custom me-2" OnClick="btnAdd_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-warning btn-custom me-2" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-custom" OnClick="btnDelete_Click" />
                </div>

                <asp:GridView ID="GridView1" runat="server" CssClass="table table-bordered table-striped"
                    AutoGenerateColumns="False" DataKeyNames="CarID" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:BoundField DataField="CarID" HeaderText="ID" ReadOnly="True" />
                        <asp:BoundField DataField="CarName" HeaderText="Car Name" />
                        <asp:BoundField DataField="Model" HeaderText="Model" />
                        <asp:BoundField DataField="Brand" HeaderText="Brand" />
                        <asp:BoundField DataField="Color" HeaderText="Color" />
                        <asp:BoundField DataField="Price" HeaderText="Price" />
                        <asp:BoundField DataField="City" HeaderText="City" />
                        <asp:CommandField ShowSelectButton="True" SelectText="Select" />
                    </Columns>
                </asp:GridView>
                            <asp:Button ID="btnBack" runat="server" Text="⬅ Back" CssClass="btn btn-outline-secondary btn-book" OnClick="btnBack_Click" />

            </div>
        </div>
    </form>
</body>
</html>
