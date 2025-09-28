<%@ Page Title="User Details"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="UserDetails.aspx.cs"
         Inherits="HotelManagementProject.UserDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Welcome, <asp:Label ID="lblWelcome" runat="server" /></h2>
    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="true"></asp:GridView>
    <p>
        <asp:Button ID="btnHotelRegistration" runat="server" Text="Click here for Hotel Registration" OnClick="btnHotelRegistration_Click" />
    </p>
</asp:Content>
