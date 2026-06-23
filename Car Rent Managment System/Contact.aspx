<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Car_Rent_Managment_System.Contact" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Contact Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .hero {
            min-height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
            url('https://images.unsplash.com/photo-1493238792000-8113da705763') center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .content-box {
            background: white;
            padding: 50px;
            border-radius: 20px;
            max-width: 900px;
            box-shadow: 0 20px 45px rgba(0,0,0,0.25);
        }

        .title {
            color: #0d6efd;
            font-weight: 700;
        }
    </style>
</head>

<body>
<form runat="server">

<div class="hero">
    <div class="content-box">

        <h1 class="title text-center mb-4">Contact Us</h1>

        <div class="row">
            <!-- Info -->
            <div class="col-md-6">
                <p class="fs-5 text-muted">
                    Have questions or need assistance?  
                    We're always ready to help.
                </p>

                <p><strong>Email:</strong> support@carrental.com</p>
                <p><strong>Phone:</strong> +1 800-555-1234</p>
                <p><strong>Address:</strong><br />
                    225 Rental Street,<br />
                    New York, USA
                </p>
            </div>

            <!-- Message -->
            <div class="col-md-6">
                <div class="mb-3">
                    <label class="form-label">Your Message</label>
                    <asp:TextBox ID="txtMessage"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="form-control"></asp:TextBox>
                </div>

                <asp:Button ID="btnSubmit"
                    runat="server"
                    Text="Send Message"
                    CssClass="btn btn-primary w-100 mb-2" />

                <asp:Button ID="btnBack"
                    runat="server"
                    Text="Back to Dashboard"
                    CssClass="btn btn-outline-secondary w-100"
                    PostBackUrl="~/CustomerHome.aspx" />
            </div>
        </div>

    </div>
</div>

</form>
</body>
</html>
