<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="System.Web.UI.Page" %>
<asp:Content ContentPlaceHolderID="body" runat="server"><h3>Distributed phones</h3>
<p>Search <asp:TextBox ID="q" runat="server"/> <asp:Button runat="server" Text="Search"/></p>
<asp:SqlDataSource ID="list" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" CancelSelectOnNullParameter="false" SelectCommand="SELECT p.Id,p.Imei,p.Telephone,c.Name AS Customer,d.Name AS Department,p.DeviceType,r.Name AS Process,p.Status FROM Phones p JOIN Customers c ON c.Id=p.CustomerId JOIN Departments d ON d.Id=c.DeptId JOIN Processes r ON r.Id=p.ProcessId WHERE p.Status='Deployed' AND (@q IS NULL OR p.Imei LIKE '%'+@q+'%' OR c.Name LIKE '%'+@q+'%' OR d.Name LIKE '%'+@q+'%' OR p.DeviceType LIKE '%'+@q+'%' OR r.Name LIKE '%'+@q+'%' OR p.Status LIKE '%'+@q+'%')">
<SelectParameters><asp:ControlParameter Name="q" ControlID="q"/></SelectParameters></asp:SqlDataSource>
<asp:GridView runat="server" DataSourceID="list" EmptyDataText="No records found."/></asp:Content>
