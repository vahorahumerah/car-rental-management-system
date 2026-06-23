<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLoginPage.aspx.cs" Inherits="Car_Rent_Managment_System.AdminLoginPage" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Login</title>
    <style>
        body {
            font-family: Arial;
            background: url('carbg.jpg') no-repeat center center fixed;
            background-size: cover;
        }
        .login-box {
            width: 350px;
            margin: 100px auto;
            padding: 25px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #333;
            text-align: center;
        }
        .login-box input, .login-box button {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        .btn {
            background: green;
            color: white;
            font-weight: bold;
            border: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>Admin Login</h2>
            <asp:TextBox ID="txtAdminId" runat="server" Placeholder="Admin ID"></asp:TextBox><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Admin Password"></asp:TextBox><br />
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>

