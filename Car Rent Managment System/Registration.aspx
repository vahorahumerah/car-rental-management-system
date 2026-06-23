<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="CarRentSystem.Registration" %>

<!DOCTYPE html>
<html>

<head runat="server">
    <title>User Registration - Car Rental System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: url('images/register-bg.jpg');
            background-size: cover;
            background-position: center;
            padding-top: 60px;
        }

        .reg-card {
            background: rgba(255, 255, 255, 0.92);
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.25);
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="container">

        <div class="row justify-content-center">
            <div class="col-md-6">

                <div class="reg-card">
                    <h3 class="text-center mb-4">Create Account</h3>

                    <asp:Label ID="lblMsg" runat="server" CssClass="text-danger fw-bold"></asp:Label>

                    <!-- Full Name -->
                    <div class="mb-3">
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Full Name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            CssClass="text-danger" ErrorMessage="Name is required." />
                    </div>

                    <!-- Email -->
                    <div class="mb-3">
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            CssClass="text-danger" ErrorMessage="Email is required." />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                            CssClass="text-danger" ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$"
                            ErrorMessage="Enter valid email." />
                    </div>

                    <!-- Mobile -->
                    <div class="mb-3">
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Placeholder="Mobile"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="txtMobile"
                            CssClass="text-danger" ErrorMessage="Mobile is required." />
                        <asp:RegularExpressionValidator ID="revMobile" runat="server" ControlToValidate="txtMobile"
                            CssClass="text-danger" ValidationExpression="^[0-9]{10}$"
                            ErrorMessage="Mobile must be 10 digits." />
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPass"
                            CssClass="text-danger" ErrorMessage="Password is required." />
                    </div>

                    <!-- Confirm Password -->
                    <div class="mb-3">
                        <asp:TextBox ID="txtCPass" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Confirm Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCPass" runat="server" ControlToValidate="txtCPass"
                            CssClass="text-danger" ErrorMessage="Confirm Password is required." />

                        <asp:CompareValidator ID="cvPass" runat="server"
                            ControlToValidate="txtCPass" ControlToCompare="txtPass"
                            CssClass="text-danger" ErrorMessage="Passwords do not match." />
                    </div>

                    <!-- Role -->
                    <div class="mb-3">
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select" AutoPostBack="true"
                            OnSelectedIndexChanged="ddlRole_SelectedIndexChanged">
                            <asp:ListItem Value="Customer">Customer</asp:ListItem>
                            <asp:ListItem Value="Driver">Driver</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Driver Fields -->
                    <div id="driverFields" runat="server" visible="false">
                        <h6 class="fw-bold mt-2">Driver Details</h6>

                        <div class="mb-3">
                            <asp:TextBox ID="txtLicense" runat="server" CssClass="form-control" Placeholder="License Number"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLicense" runat="server" ControlToValidate="txtLicense"
                                CssClass="text-danger" ErrorMessage="License Number required." />
                        </div>

                        <div class="mb-3">
                            <asp:TextBox ID="txtVehicleType" runat="server" CssClass="form-control" Placeholder="Vehicle Type"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvVehicle" runat="server" ControlToValidate="txtVehicleType"
                                CssClass="text-danger" ErrorMessage="Vehicle Type required." />
                        </div>
                    </div>

                    <!-- Register Button -->
                    <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-success w-100"
                        Text="Register" OnClick="btnRegister_Click" />

                    <div class="text-center mt-3">
                        <a href="Login.aspx">Already have an account? Login</a>
                    </div>

                </div>

            </div>
        </div>

    </div>
</form>

</body>
</html>
