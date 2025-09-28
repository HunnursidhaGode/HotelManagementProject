<%@ Page Title="Hotel Registration"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="HotelRegistration.aspx.cs"
         Inherits="HotelManagementProject.HotelRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Page background (doesn't hijack body so master header stays visible) */
        .page-background {
            min-height: 72vh;               /* leave room for master header */
            padding: 40px 0 60px;
            background-image: url('<%= ResolveUrl("~/Images/hotel2.jpg") %>');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            box-sizing: border-box;
        }

        /* Inner wrapper to constrain width and center horizontally */
        .page-inner {
            width: 95%;
            max-width: 720px;
            margin: 0 auto;
        }

        /* Centered form panel */
        .hotel-panel {
            background-color: rgba(255,255,255,0.95);
            border-radius: 12px;
            box-shadow: 0 8px 28px rgba(0,0,0,0.18);
            padding: 28px;
            text-align: center; /* center content horizontally */
        }

        .hotel-panel h2 {
            margin: 0 0 16px;
            font-size: 28px;
            color: #213547;
            font-weight: 700;
        }

        /* Table to layout fields — shrink to fit and center */
        .hotel-panel table {
            width: 100%;
            max-width: 520px;
            margin: 12px auto 8px; /* center the table inside panel */
            border-collapse: collapse;
        }

        .hotel-panel td {
            padding: 10px 8px;
            vertical-align: middle;
        }

        /* Labels */
        .hotel-panel td:first-child {
            text-align: right;
            padding-right: 16px;
            width: 38%;
            font-weight: 600;
            color: #2d3e50;
        }

        .hotel-panel td:last-child {
            text-align: left;
            width: 62%;
        }

        /* Inputs and controls */
        .hotel-panel input[type="text"],
        .hotel-panel select {
            width: 100%;
            padding: 9px 10px;
            border: 1px solid #c7d0d9;
            border-radius: 6px;
            font-size: 14px;
            box-sizing: border-box;
        }

        /* Radio and check group alignment */
        .control-group {
            display: flex;
            gap: 14px;
            align-items: center;
            justify-content: flex-start;
        }

        /* Button */
        .hotel-panel .btn {
            display: inline-block;
            margin-top: 16px;
            padding: 12px 22px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            background: linear-gradient(180deg,#2e8f4d,#1e6c38);
            color: white;
            box-shadow: 0 6px 14px rgba(30,108,56,0.25);
        }
        .hotel-panel .btn:hover { opacity: 0.95; transform: translateY(-1px); }

        /* Message label */
        .message {
            margin-top: 12px;
            font-weight: 600;
        }

        /* Responsive */
        @media (max-width: 560px) {
            .hotel-panel td:first-child { text-align: left; padding-right: 8px; display: block; width: 100%; }
            .hotel-panel td:last-child { display: block; width: 100%; margin-top: 6px; }
            .hotel-panel table { max-width: 100%; }
            .control-group { flex-direction: column; align-items: flex-start; gap: 8px; }
        }
    </style>

    <div class="page-background">
        <div class="page-inner">
            <div class="hotel-panel">
                <h2>Hotel Registration</h2>

                <table>
                    <tr>
                        <td><label for="txtUsername">Username:</label></td>
                        <td>
                            <asp:TextBox ID="txtUsername" runat="server" ReadOnly="true" CssClass="input-text" />
                        </td>
                    </tr>

                    <tr>
                        <td>Room Type:</td>
                        <td>
                            <div class="control-group">
                                <asp:RadioButton ID="rdoDeluxe" runat="server" GroupName="RoomType" Text="Deluxe" />
                                <asp:RadioButton ID="rdoOrdinary" runat="server" GroupName="RoomType" Text="Ordinary" />
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td>Amenities:</td>
                        <td>
                            <div class="control-group">
                                <asp:CheckBox ID="chkAC" runat="server" Text="AC" />
                                <asp:CheckBox ID="chkComputer" runat="server" Text="Computer" />
                            </div>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="2" style="text-align:center;">
                            <asp:Button ID="btnRegisterHotel" runat="server" Text="Register Hotel"
                                        CssClass="btn" OnClick="btnRegisterHotel_Click" />
                        </td>
                    </tr>
                </table>

                <asp:Label ID="lblMsg" runat="server" CssClass="message" ForeColor="Green" />
            </div>
        </div>
    </div>
</asp:Content>
