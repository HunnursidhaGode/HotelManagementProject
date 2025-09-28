<%@ Page Title="User Registration"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="UserRegistration.aspx.cs"
         Inherits="HotelManagementProject.UserRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Page wrapper will hold the background image but won't hijack the body layout,
           so master page header remains visible above this content. */
        .page-background {
            min-height: 70vh; /* leave space for header from master page */
            padding: 40px 0 80px; /* top padding so header doesn't overlap */
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }

        /* Center the content area horizontally */
        .page-inner {
            width: 95%;
            max-width: 1000px; /* increased page width */
            margin: 0 auto;
            box-sizing: border-box;
            padding: 0 20px;
        }

        /* Registration container (form panel) */
        .registration-container {
            max-width: 800px; /* bigger form width */
            margin: 30px auto;
            padding: 30px;
            background-color: rgba(255, 255, 255, 0.92);
            box-shadow: 0 6px 20px rgba(0,0,0,0.25);
            border-radius: 12px;
        }

        .registration-container h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
            font-size: 28px;
        }

        .registration-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .registration-container td {
            padding: 8px 10px;
            vertical-align: middle;
        }

        .registration-container label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #444;
        }

        .registration-container input[type="text"],
        .registration-container input[type="password"],
        .registration-container textarea,
        .registration-container select {
            width: 100%;
            padding: 9px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        .gender-language {
            display: flex;
            gap: 18px;
            align-items: center;
        }

        .registration-container .btn-full {
            width: 100%;
            padding: 12px;
            background-color: #2f8f4a;
            color: #fff;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        .registration-container .btn-full:hover {
            background-color: #26783e;
        }

        .message {
            text-align: center;
            margin-top: 12px;
            font-weight: 600;
        }

        /* Responsive tweaks */
        @media (max-width: 640px) {
            .registration-container { padding: 20px; }
            .registration-container h2 { font-size: 22px; }
            .gender-language { flex-direction: column; align-items: flex-start; gap: 8px; }
        }
    </style>

    <!-- Use ResolveUrl to ensure the ~/ path resolves correctly -->
    <div class="page-background" style="background-image: url('<%= ResolveUrl("~/Images/hotel2.jpg") %>');">
        <div class="page-inner">
            <div class="registration-container">
                <h2>User Registration</h2>
                <table>
                    <tr>
                        <td><label for="txtFirstName">First Name:</label></td>
                        <td><asp:TextBox ID="txtFirstName" runat="server" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtLastName">Last Name:</label></td>
                        <td><asp:TextBox ID="txtLastName" runat="server" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtUsername">Username:</label></td>
                        <td><asp:TextBox ID="txtUsername" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Gender:</td>
                        <td class="gender-language">
                            <asp:RadioButton ID="rdoMale" runat="server" GroupName="Gender" Text="Male" />
                            <asp:RadioButton ID="rdoFemale" runat="server" GroupName="Gender" Text="Female" />
                        </td>
                    </tr>
                    <tr>
                        <td><label for="txtPassword">Password:</label></td>
                        <td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtConfirmPassword">Confirm Password:</label></td>
                        <td><asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtEmail">Email:</label></td>
                        <td><asp:TextBox ID="txtEmail" runat="server" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtPhone">Phone:</label></td>
                        <td><asp:TextBox ID="txtPhone" runat="server" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtAddress">Address:</label></td>
                        <td><asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" /></td>
                    </tr>
                    <tr>
                        <td><label for="txtAge">Age:</label></td>
                        <td><asp:TextBox ID="txtAge" runat="server" /></td>
                    </tr>
                    <tr>
                        <td>Languages Known:</td>
                        <td class="gender-language">
                            <asp:CheckBox ID="chkEnglish" runat="server" Text="English" />
                            <asp:CheckBox ID="chkTelugu" runat="server" Text="Telugu" />
                            <asp:CheckBox ID="chkHindi" runat="server" Text="Hindi" />
                        </td>
                    </tr>
                    <tr>
                        <td><label for="ddlCountry">Country:</label></td>
                        <td>
                            <asp:DropDownList ID="ddlCountry" runat="server">
                                <asp:ListItem Text="Select" Value="" />
                                <asp:ListItem Text="India" Value="India" />
                                <asp:ListItem Text="USA" Value="USA" />
                                <asp:ListItem Text="UK" Value="UK" />
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:Button ID="btnRegister" runat="server" CssClass="btn-full" Text="Register" OnClick="btnRegister_Click" />
                        </td>
                    </tr>
                </table>
                <asp:Label ID="lblMsg" runat="server" CssClass="message" ForeColor="Red" />
            </div>
        </div>
    </div>
</asp:Content>
