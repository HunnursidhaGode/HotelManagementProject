<%@ Page Title="Hotel Details"
         Language="C#"
         MasterPageFile="~/Site1.Master"
         AutoEventWireup="true"
         CodeBehind="HotelDetails.aspx.cs"
         Inherits="HotelManagementProject.HotelDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Welcome, <asp:Label ID="lblWelcome" runat="server" /></h2>
    <h3>Your Hotel Registrations</h3>
    <asp:GridView ID="gvHotels" runat="server" AutoGenerateColumns="true"></asp:GridView>
</asp:Content>
