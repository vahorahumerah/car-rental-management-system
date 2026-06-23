<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Car_Rent_Managment_System.About" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>About Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .hero {
            min-height: 100vh;
            background: linear-gradient(rgba(13,110,253,0.7), rgba(13,110,253,0.7)),
            url('https://images.unsplash.com/photo-1503376780353-7e6692767b70') center/cover no-repeat;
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
    <div class="content-box text-center">

        <h1 class="title mb-4">About Car Rental System</h1>

        <p class="text-muted fs-5">
            We provide a smart, fast, and affordable car rental experience.
            Our goal is to make traveling comfortable and stress-free.
        </p>

        <div class="row mt-4 text-start">
            <div class="col-md-6">
                <ul>
                    <li>Modern & well-maintained cars</li>
                    <li>Easy online booking</li>
                    <li>Affordable pricing</li>
                </ul>
            </div>
            <div class="col-md-6">
                <ul>
                    <li>Professional drivers</li>
                    <li>Safe and secure rides</li>
                    <li>24×7 customer support</li>
                </ul>
            </div>
        </div>

        <asp:Button ID="btnBack"
            runat="server"
            Text="Back to Dashboard"
            CssClass="btn btn-outline-primary mt-4 px-4"
            PostBackUrl="~/CustomerHome.aspx" />
    </div>
</div>

</form>
</body>
</html>
