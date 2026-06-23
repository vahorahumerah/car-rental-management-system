<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CarRentSystem.Login" %>

<!DOCTYPE html>
<html>

<head runat="server">
    <title>Login - Car Rental System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: url('images/login-bg.jpg');
            background-size: cover;
            background-position: center;
            height: 100vh;
            padding-top: 60px;
        }

        .login-card {
            background: rgba(255, 255, 255, 0.90);
            border-radius: 14px;
            padding: 35px;
            box-shadow: 0px 8px 25px rgba(0, 0, 0, 0.25);
        }

        .title {
            font-weight: 700;
            color: #333;
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">
        <div class="container">

            <div class="row justify-content-center">
                <div class="col-md-5">

                    <div class="login-card">
                        <h3 class="text-center title mb-3">User Login</h3>

                        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger fw-bold"></asp:Label><br />

                        <div class="mb-3">
                            <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" Placeholder="Email or Username"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password"
                                Placeholder="Password"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                                <asp:ListItem>Customer</asp:ListItem>
                                <asp:ListItem>Driver</asp:ListItem>
                                <asp:ListItem>Admin</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <asp:Button ID="btnLogin" runat="server" Text="Login"
                            CssClass="btn btn-primary w-100"
                            OnClick="btnLogin_Click" />

                        <div class="text-center mt-3">
                            <a href="Registration.aspx">Create new account?</a>
                        </div>
                    </div>

                </div>
            </div>

        </div>
    </form>

</body>

</html>
