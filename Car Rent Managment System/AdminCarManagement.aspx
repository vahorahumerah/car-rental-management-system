<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="AdminCarManagement.aspx.cs"
    Inherits="CarRentSystem.AdminCarManagement" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Car Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f5f7fb;
        }

        .page-card {
            background: #fff;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            margin-bottom: 25px;
        }

        .table th {
            background-color: #0d6efd;
            color: #fff;
            text-align: center;
            vertical-align: middle;
        }

        .table td {
            text-align: center;
            vertical-align: middle;
        }

        .form-label {
            font-weight: 500;
        }

        .img-thumb {
            width: 100px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server" class="container mt-4">

    <!-- HEADER -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="m-0">🚗 Car Management</h3>
        <asp:Button ID="btnBack" runat="server"
            Text="← Back"
            CssClass="btn btn-outline-secondary"
            OnClick="btnBack_Click" />
    </div>

    <!-- MESSAGE -->
    <asp:Label ID="lblMsg" runat="server"
        CssClass="text-danger fw-bold mb-2 d-block"></asp:Label>

    <!-- FORM CARD -->
    <div class="page-card">
        <h5 class="mb-3">Add / Edit Car</h5>

        <div class="row g-3">

            <asp:HiddenField ID="hfCarID" runat="server" />

            <div class="col-md-4">
                <label class="form-label">Car Name</label>
                <asp:TextBox ID="txtCarName" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">Model</label>
                <asp:TextBox ID="txtModel" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">Brand</label>
                <asp:TextBox ID="txtBrand" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">Color</label>
                <asp:TextBox ID="txtColor" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">Price / Km</label>
                <asp:TextBox ID="txtPrice" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">City</label>
                <asp:TextBox ID="txtCity" runat="server"
                    CssClass="form-control" />
            </div>

            <div class="col-md-4">
                <label class="form-label">Car Image</label>
                <asp:FileUpload ID="fuImage" runat="server"
                    CssClass="form-control" />
                <img id="imgPreview" runat="server"
                    class="img-thumb mt-2" />
            </div>
        </div>

        <div class="mt-3">
            <asp:Button ID="btnAdd" runat="server"
                Text="Add Car"
                CssClass="btn btn-success"
                OnClick="btnAdd_Click" />

            <asp:Button ID="btnUpdate" runat="server"
                Text="Update Car"
                CssClass="btn btn-primary"
                OnClick="btnUpdate_Click"
                Visible="false" />

            <asp:Button ID="btnCancel" runat="server"
                Text="Cancel"
                CssClass="btn btn-secondary"
                OnClick="btnCancel_Click"
                Visible="false" />
        </div>
    </div>

    <!-- TABLE CARD -->
    <div class="page-card">
        <asp:GridView ID="gvCars" runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-bordered table-hover"
            OnRowCommand="gvCars_RowCommand">

            <Columns>
                <asp:BoundField DataField="CarID" HeaderText="ID" />
                <asp:BoundField DataField="CarName" HeaderText="Car Name" />
                <asp:BoundField DataField="Model" HeaderText="Model" />
                <asp:BoundField DataField="Brand" HeaderText="Brand" />
                <asp:BoundField DataField="Color" HeaderText="Color" />
                <asp:BoundField DataField="PricePerKm" HeaderText="Price / Km" />
                <asp:BoundField DataField="City" HeaderText="City" />

                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <img src='<%# Eval("CarPic") %>' class="img-thumb" />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkEdit" runat="server"
                            CommandName="editCar"
                            CommandArgument='<%# Eval("CarID") %>'
                            CssClass="text-primary">Edit</asp:LinkButton>
                        &nbsp;|&nbsp;
                        <asp:LinkButton ID="lnkDelete" runat="server"
                            CommandName="deleteCar"
                            CommandArgument='<%# Eval("CarID") %>'
                            CssClass="text-danger"
                            OnClientClick="return confirm('Are you sure you want to delete this car?');">
                            Delete
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>

</form>
</body>
</html>
