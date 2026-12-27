<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="System.Web.UI.Page" %>
<asp:Content ContentPlaceHolderID="body" runat="server"><h3>Dashboard</h3><asp:DetailsView runat="server" DataSourceID="sum"/>
<asp:SqlDataSource ID="sum" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT (SELECT COUNT(*) FROM Phones) AS Phones,(SELECT COUNT(*) FROM Phones WHERE Status='Deployed') AS Deployed,(SELECT COUNT(*) FROM Customers) AS Customers,(SELECT COUNT(*) FROM Departments) AS Departments"/>
</asp:Content>
