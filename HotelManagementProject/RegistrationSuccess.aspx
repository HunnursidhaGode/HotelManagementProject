<%@ Page Title="Registration Success"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="RegistrationSuccess.aspx.cs"
         Inherits="HotelManagementProject.RegistrationSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="text-align:center; margin-top:50px;">
        <h2>Registration Successful!</h2>
        <p><asp:Button ID="btnGoLogin" runat="server" Text="Click Here to Login" OnClick="btnGoLogin_Click" /></p>
    </div>
</asp:Content>
