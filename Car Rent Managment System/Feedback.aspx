<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Car_Rent_Managment_System.Feedback" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Feedback</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f2f6ff;   /* SAME AS CUSTOMER DASHBOARD */
            font-family: 'Segoe UI', sans-serif;
        }

        .feedback-card {
            max-width: 480px;
            margin: 90px auto;
            padding: 30px;
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
        }

        .feedback-title {
            color: #0d6efd;
            font-weight: 600;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="feedback-card">

        <h4 class="feedback-title text-center mb-4">Share Your Feedback</h4>

        <div class="mb-3">
            <label class="fw-semibold">Your Message</label>
            <asp:TextBox ID="txtMessage"
                runat="server"
                TextMode="MultiLine"
                Rows="5"
                CssClass="form-control"
                placeholder="Write your feedback here..."></asp:TextBox>
        </div>

        <!-- Buttons -->
        <asp:Button ID="btnSubmit"
            runat="server"
            Text="Submit Feedback"
            CssClass="btn btn-primary w-100"
            OnClick="btnSubmit_Click" />

        <asp:Button ID="btnBack"
            runat="server"
            Text="Back"
            CssClass="btn btn-outline-secondary w-100 mt-2"
            CausesValidation="false"
            PostBackUrl="~/CustomerHome.aspx" />

        <asp:Label ID="lblMessage"
            runat="server"
            CssClass="d-block mt-3 fw-semibold text-success text-center"></asp:Label>

    </div>

</form>
</body>
</html>
