<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="DriverDetails.aspx.cs"
    Inherits="CarRentSystem.DriverDetails" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Driver Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f5f7fb;
        }

        .page-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            margin-bottom: 25px;
        }

        .img-thumb {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
        }

        .navbar-brand {
            color: white !important;
            font-weight: 600;
            font-size: 20px;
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
    </style>
</head>

<body>
<form id="form1" runat="server" class="container mt-4">

    <!-- TOP NAVBAR -->
    <nav class="navbar navbar-dark bg-dark px-3 mb-4 rounded">
        <span class="navbar-brand">🧑‍✈️ Driver Management</span>
        <div>
            <span class="text-white me-3">Welcome, Admin</span>
            <a href="AdminHome.aspx" class="btn btn-sm btn-warning">Home</a>
            <a href="Logout.aspx" class="btn btn-sm btn-danger ms-2">Logout</a>
        </div>
    </nav>

    <!-- FORM CARD -->
    <div class="page-card">
        <h4 class="mb-3">Add / Edit Driver</h4>

        <!-- Validation summary -->
        <asp:ValidationSummary ID="ValidationSummary1" runat="server"
            ForeColor="Red" HeaderText="Fix errors:" />

        <div class="row g-3">
            <asp:HiddenField ID="hfDriverID" runat="server" />

            <div class="col-md-2">
                <label class="form-label">Name</label>
                <asp:TextBox ID="txtName" CssClass="form-control" runat="server" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Name is required" Display="None" />
            </div>

            <div class="col-md-2">
                <label class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" CssClass="form-control" runat="server" />
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                    ControlToValidate="txtAddress"
                    ErrorMessage="Address is required" Display="None" />
            </div>

            <div class="col-md-2">
                <label class="form-label">Contact</label>
                <asp:TextBox ID="txtContact" CssClass="form-control" runat="server" />
                <asp:RequiredFieldValidator ID="rfvContact" runat="server"
                    ControlToValidate="txtContact"
                    ErrorMessage="Contact is required" Display="None" />
                <asp:RegularExpressionValidator ID="revContact" runat="server"
                    ControlToValidate="txtContact"
                    ValidationExpression="^\d{10}$"
                    ErrorMessage="Invalid contact number"
                    Display="None" />
            </div>

            <div class="col-md-2">
                <label class="form-label">License No</label>
                <asp:TextBox ID="txtLicense" CssClass="form-control" runat="server" />
                <asp:RequiredFieldValidator ID="rfvLicense" runat="server"
                    ControlToValidate="txtLicense"
                    ErrorMessage="License No is required" Display="None" />
            </div>

            <div class="col-md-2">
                <label class="form-label">City</label>
                <asp:TextBox ID="txtCity" CssClass="form-control" runat="server" />
                <asp:RequiredFieldValidator ID="rfvCity" runat="server"
                    ControlToValidate="txtCity"
                    ErrorMessage="City is required" Display="None" />
            </div>

            <div class="col-md-2">
                <label class="form-label">Photo</label>
                <asp:FileUpload ID="fuPhoto" CssClass="form-control" runat="server" />
            </div>
        </div>

        <div class="mt-3">
            <asp:Button ID="btnAdd" runat="server"
                Text="Add Driver"
                CssClass="btn btn-primary"
                OnClick="btnAdd_Click" />

            <asp:Button ID="btnUpdate" runat="server"
                Text="Update Driver"
                CssClass="btn btn-success"
                OnClick="btnUpdate_Click"
                Visible="false" />

            <asp:Button ID="btnCancel" runat="server"
                Text="Cancel"
                CssClass="btn btn-secondary"
                OnClick="btnCancel_Click"
                Visible="false" />
        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="text-success mt-2 d-block" />
    </div>

    <!-- GRID CARD -->
    <div class="page-card">
        <asp:GridView ID="gvDrivers" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="DriverID"
            CssClass="table table-bordered table-hover"
            OnRowCommand="gvDrivers_RowCommand">

            <Columns>
                <asp:BoundField DataField="DriverID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Address" HeaderText="Address" />
                <asp:BoundField DataField="Contact" HeaderText="Contact" />
                <asp:BoundField DataField="LicenseNo" HeaderText="License No" />
                <asp:BoundField DataField="City" HeaderText="City" />

                <asp:TemplateField HeaderText="Photo">
                    <ItemTemplate>
                        <img src='<%# ResolveUrl("~/images/" + Eval("Photo")) %>' class="img-thumb" />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnEdit" runat="server"
                            Text="Edit"
                            CommandName="EditDriver"
                            CommandArgument='<%# Eval("DriverID") %>'
                            CausesValidation="false" />

                        &nbsp;|&nbsp;

                        <asp:LinkButton ID="btnDelete" runat="server"
                            Text="Delete"
                            CommandName="DeleteDriver"
                            CommandArgument='<%# Eval("DriverID") %>'
                            CausesValidation="false"
                            OnClientClick="return confirm('Delete this driver?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

</form>
</body>
</html>
