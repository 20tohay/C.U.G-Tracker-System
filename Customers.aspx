<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="CrudPage" %>
<script runat="server">
 void Page_Init() { Wire(grid, form, msg); }
</script>
<asp:Content ContentPlaceHolderID="body" runat="server">
<h3>Customers</h3>
<asp:Label ID="msg" runat="server"/>
<asp:SqlDataSource ID="depts" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT Id,Name FROM Departments ORDER BY Name"/>
<asp:DetailsView ID="form" runat="server" DataSourceID="one" DataKeyNames="Id" DefaultMode="Insert" AutoGenerateRows="false" AutoGenerateInsertButton="true" AutoGenerateEditButton="true" >
<Fields>
<asp:TemplateField HeaderText="Name"><EditItemTemplate><asp:TextBox ID="c3" runat="server"  Text='<%# Bind("Name") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Department"><EditItemTemplate><asp:DropDownList ID="c4" runat="server" AppendDataBoundItems="true" DataSourceID="depts" DataTextField="Name" DataValueField="Id" SelectedValue='<%# Bind("DeptId") %>'><asp:ListItem Value="">Select</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Location"><EditItemTemplate><asp:DropDownList ID="c5" runat="server" AppendDataBoundItems="true"  SelectedValue='<%# Bind("Location") %>'><asp:ListItem Value="">Select</asp:ListItem><asp:ListItem>Head Office</asp:ListItem><asp:ListItem>North Branch</asp:ListItem><asp:ListItem>South Branch</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:CheckBoxField DataField="IsActive" HeaderText="Active" InsertVisible="false"/>
</Fields></asp:DetailsView>
<asp:SqlDataSource ID="one" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT * FROM Customers WHERE Id=@Id"
 InsertCommand="INSERT Customers(Name,DeptId,Location) VALUES(@Name,@DeptId,@Location)" UpdateCommand="UPDATE Customers SET Name=@Name,DeptId=@DeptId,Location=@Location,IsActive=@IsActive WHERE Id=@Id">
<SelectParameters><asp:ControlParameter Name="Id" ControlID="grid"/></SelectParameters></asp:SqlDataSource>
<p>Search <asp:TextBox ID="q" runat="server"/> <asp:Button runat="server" Text="Search"/></p>
<asp:SqlDataSource ID="list" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" CancelSelectOnNullParameter="false" SelectCommand="SELECT c.Id,c.Name,d.Name AS Department,c.Location,c.IsActive FROM Customers c JOIN Departments d ON d.Id=c.DeptId WHERE @q IS NULL OR c.Name LIKE '%'+@q+'%' OR d.Name LIKE '%'+@q+'%' OR c.Location LIKE '%'+@q+'%'">
<SelectParameters><asp:ControlParameter Name="q" ControlID="q"/></SelectParameters></asp:SqlDataSource>
<asp:GridView ID="grid" runat="server" DataSourceID="list" DataKeyNames="Id" EmptyDataText="No records found.">
<Columns><asp:CommandField ShowSelectButton="true" SelectText="Edit"/></Columns></asp:GridView>
</asp:Content>


