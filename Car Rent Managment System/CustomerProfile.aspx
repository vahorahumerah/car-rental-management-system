<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CustomerProfile.aspx.cs"
    Inherits="CarRentSystem.CustomerProfile" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Profile</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .profile-box {
            max-width: 550px;
            margin: 40px auto;
            padding: 25px;
            border-radius: 12px;
            background: #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .profile-photo {
            width: 130px;
            height: 130px;
            border-radius: 50%;
            object-fit: cover;
        }
    </style>
</head>

<body class="bg-light">
<form id="form1" runat="server">

<div class="profile-box">

    <h3 class="text-center mb-3">Customer Profile</h3>

    <div class="text-center mb-3">
        <asp:Image ID="imgPhoto" runat="server" CssClass="profile-photo" />
        <asp:FileUpload ID="filePhoto" runat="server"
            CssClass="form-control mt-2" Visible="false" />
    </div>

    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <label>Name</label>
    <asp:TextBox ID="txtName" runat="server"
        CssClass="form-control" ReadOnly="true" />

    <label class="mt-2">Email</label>
    <asp:TextBox ID="txtEmail" runat="server"
        CssClass="form-control" ReadOnly="true" />

    <label class="mt-2">Mobile</label>
    <asp:TextBox ID="txtMobile" runat="server"
        CssClass="form-control" ReadOnly="true" MaxLength="10" />

    <asp:RegularExpressionValidator
        ID="revMobile"
        runat="server"
        ControlToValidate="txtMobile"
        ValidationGroup="profile"
        ValidationExpression="^[6-9]\d{9}$"
        ErrorMessage="❌ Enter valid 10-digit mobile number"
        CssClass="text-danger"
        Display="Dynamic" />

    <label class="mt-2">City</label>
    <asp:TextBox ID="txtCity" runat="server"
        CssClass="form-control" ReadOnly="true" />

    <!-- CHANGE PASSWORD -->
    <asp:Button ID="btnShowPasswordBox"
        runat="server"
        Text="Change Password"
        CssClass="btn btn-outline-danger mt-3 w-100"
        CausesValidation="false"
        OnClick="btnShowPasswordBox_Click" />

    <asp:Panel ID="pnlPassword" runat="server" Visible="false" class="mt-3">

        <label>Old Password</label>
        <asp:TextBox ID="txtOldPass" runat="server"
            TextMode="Password" CssClass="form-control" />

        <label class="mt-2">New Password</label>
        <asp:TextBox ID="txtNewPass" runat="server"
            TextMode="Password" CssClass="form-control" />

        <label class="mt-2">Confirm Password</label>
        <asp:TextBox ID="txtConfirmPass" runat="server"
            TextMode="Password" CssClass="form-control" />

        <asp:Button ID="btnChangePass"
            runat="server"
            Text="Update Password"
            CssClass="btn btn-danger mt-3 w-100"
            CausesValidation="false"
            OnClick="btnChangePass_Click" />
    </asp:Panel>

    <!-- EDIT -->
    <asp:Button ID="btnEdit"
        runat="server"
        Text="Edit Profile"
        CssClass="btn btn-warning mt-4 w-100"
        CausesValidation="false"
        OnClick="btnEdit_Click" />

    <!-- SAVE / CANCEL -->
    <div class="d-flex justify-content-between mt-3">
        <asp:Button ID="btnSave"
            runat="server"
            Text="Save"
            CssClass="btn btn-primary"
            ValidationGroup="profile"
            Visible="false"
            OnClick="btnSave_Click" />

        <asp:Button ID="btnCancel"
            runat="server"
            Text="Cancel"
            CssClass="btn btn-secondary"
            CausesValidation="false"
            Visible="false"
            OnClick="btnCancel_Click" />

        <asp:Button ID="btnBack"
            runat="server"
            Text="Back"
            CssClass="btn btn-secondary"
            CausesValidation="false"
            PostBackUrl="~/CustomerHome.aspx" />
    </div>

</div>
</form>
</body>
</html>
