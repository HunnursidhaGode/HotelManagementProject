<%@ Page Title="Home"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="Default.aspx.cs"
         Inherits="HotelManagementProject._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-container">
        <h1>Welcome to Hotel Management</h1>
        <p class="home-desc">Manage your hotel bookings, users, and hotel registrations easily.</p>

        <div class="button-group">
            <asp:Button ID="btnGoLogin" runat="server" CssClass="btn" Text="Go to Login" OnClick="btnGoLogin_Click" />
            <asp:Button ID="btnNewUser" runat="server" CssClass="btn" Text="New User Registration" OnClick="btnNewUser_Click" />
        </div>
    </div>

    <style>
        /* Full page background image */
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-image: url('Images/hotel2.jpg'); /* Add your hotel image here */
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            height: 100vh;
        }

        /* Centered container with overlay */
        .home-container {
            position: relative;
            max-width: 600px;
            margin: 80px auto;
            padding: 40px;
            background-color: rgba(0, 0, 0, 0.6); /* semi-transparent dark overlay */
            border-radius: 15px;
            text-align: center;
            color: white;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        .home-container h1 {
            font-size: 36px;
            margin-bottom: 20px;
            color: #ffd700; /* gold color for emphasis */
        }

        .home-desc {
            font-size: 16px;
            margin-bottom: 30px;
            color: #ffffff;
        }

        .button-group {
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .btn {
            padding: 12px 25px;
            font-size: 16px;
            color: white;
            background-color: #004080;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn:hover {
            background-color: #0066cc;
            transform: scale(1.05);
        }

        @media (max-width: 650px) {
            .home-container {
                margin: 50px 20px;
                padding: 30px 20px;
            }

            .button-group {
                flex-direction: column;
                gap: 15px;
            }
        }
    </style>
</asp:Content>
