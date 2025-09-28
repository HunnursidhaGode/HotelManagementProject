<%@ Page Title="Login"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="Login.aspx.cs"
         Inherits="HotelManagementProject.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="width:400px; margin:50px auto; text-align:center;">
        <h2>Login</h2>
        <table>
            <tr><td>Username:</td><td><asp:TextBox ID="txtUsername" runat="server" /></td></tr>
            <tr><td>Password:</td><td><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></td></tr>
            <tr><td colspan="2">
                <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
            </td></tr>
        </table>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" />
    </div>
</asp:Content>
