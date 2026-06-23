<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ManageUsers.aspx.cs"
    Inherits="CarRentSystem.ManageUsers" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Users</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        /* page background same as dashboard */
        body {
            background-color: #f5f7fb;
        }

        /* main white card */
        .page-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        /* heading */
        .page-title {
            font-size: 26px;
            font-weight: 600;
            text-align: center;
            margin-bottom: 20px;
        }

        /* grid header */
        .gridview th {
            background-color: #0d6efd;
            color: #fff;
            text-align: center;
            vertical-align: middle;
        }

        /* grid cells */
        .gridview td {
            text-align: center;
            vertical-align: middle;
        }

        /* buttons */
        .gridview a {
            padding: 4px 12px;
            border-radius: 20px;
            text-decoration: none;
        }
    </style>
</head>

<body>
<form runat="server" class="container mt-5">

    <div class="page-card">

        <div class="page-title">Manage Users</div>
        <div class="d-flex justify-content-between align-items-center mb-3">
    <asp:Button ID="btnBack" runat="server"
        Text="← Back"
        PostBackUrl="~/AdminHome.aspx"
                CssClass="btn btn-outline-secondary"
 />

</div>

        <asp:GridView ID="GridView1" runat="server"
            CssClass="table table-bordered table-hover gridview"
            AutoGenerateColumns="False"
            DataKeyNames="UserID"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting">

            <Columns>

                <asp:CommandField ShowEditButton="True"
                                  ShowDeleteButton="True"
                                  EditText="Edit"
                                  UpdateText="Save"
                                  CancelText="Cancel"
                                  DeleteText="Delete" />

                <asp:BoundField DataField="UserID" HeaderText="User ID" ReadOnly="True" />

                <asp:BoundField DataField="Name" HeaderText="Name" />

                <asp:BoundField DataField="Email" HeaderText="Email" />

                <asp:BoundField DataField="Mobile" HeaderText="Mobile" />

                <asp:BoundField DataField="Password" HeaderText="Password" />

                <asp:BoundField DataField="Role" HeaderText="Role" />

            </Columns>
        </asp:GridView>

    </div>

</form>
</body>
</html>
