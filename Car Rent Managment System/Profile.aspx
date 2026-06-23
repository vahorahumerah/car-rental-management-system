<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="CarRentSystem.Profile" %>

<!DOCTYPE html>
<html>

<head runat="server">
    <title>My Profile - Car Rental System</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #eef2f7; }

        .profile-card {
            background: #fff;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0px 5px 16px rgba(0,0,0,0.15);
            margin-top: 40px;
        }

        .profile-img {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #ddd;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container col-md-6">

    <div class="profile-card">

        <h3 class="mb-4 text-center">My Profile</h3>

        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger fw-bold"></asp:Label>

        <!-- Profile Image -->
        <div class="text-center mb-3">
            <asp:Image ID="imgPhoto" runat="server" CssClass="profile-img" />
        </div>

        <div class="mb-3">
            <asp:FileUpload ID="filePhoto" runat="server" CssClass="form-control" />
        </div>

        <!-- Name -->
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <!-- Email (read only) -->
        <div class="mb-3">
            <label class="form-label">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <!-- Mobile -->
        <div class="mb-3">
            <label class="form-label">Mobile</label>
            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <asp:Button ID="btnUpdate" runat="server" 
            CssClass="btn btn-primary w-100 mb-3" Text="Update Profile" 
            OnClick="btnUpdate_Click" />

        <hr />

        <h5>Change Password</h5>

        <div class="mb-3">
            <asp:TextBox ID="txtOldPass" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Old Password"></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtNewPass" runat="server" CssClass="form-control" TextMode="Password" Placeholder="New Password"></asp:TextBox>
        </div>

        <asp:Button ID="btnChangePass" runat="server"
            CssClass="btn btn-warning w-100"
            Text="Change Password" OnClick="btnChangePass_Click" />

    </div>
</div>

</form>
</body>
</html>
