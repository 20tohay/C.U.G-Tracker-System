<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="CrudPage" %>
<script runat="server">
 void Page_Init() { Wire(grid, form, msg); }
</script>
<asp:Content ContentPlaceHolderID="body" runat="server">
<h3>Departments</h3>
<asp:Label ID="msg" runat="server"/>
<asp:DetailsView ID="form" runat="server" DataSourceID="one" DataKeyNames="Id" DefaultMode="Insert" AutoGenerateRows="false" AutoGenerateInsertButton="true" AutoGenerateEditButton="true" >
<Fields>
<asp:TemplateField HeaderText="Code"><EditItemTemplate><asp:TextBox ID="c1" runat="server"  Text='<%# Bind("Code") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Name"><EditItemTemplate><asp:TextBox ID="c2" runat="server"  Text='<%# Bind("Name") %>'/></EditItemTemplate></asp:TemplateField>
<asp:CheckBoxField DataField="IsActive" HeaderText="Active" InsertVisible="false"/>
</Fields></asp:DetailsView>
<asp:SqlDataSource ID="one" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT * FROM Departments WHERE Id=@Id"
 InsertCommand="INSERT Departments(Code,Name) VALUES(@Code,@Name)" UpdateCommand="UPDATE Departments SET Code=@Code,Name=@Name,IsActive=@IsActive WHERE Id=@Id">
<SelectParameters><asp:ControlParameter Name="Id" ControlID="grid"/></SelectParameters></asp:SqlDataSource>
<p>Search <asp:TextBox ID="q" runat="server"/> <asp:Button runat="server" Text="Search"/></p>
<asp:SqlDataSource ID="list" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" CancelSelectOnNullParameter="false" SelectCommand="SELECT * FROM Departments WHERE @q IS NULL OR Code LIKE '%'+@q+'%' OR Name LIKE '%'+@q+'%'">
<SelectParameters><asp:ControlParameter Name="q" ControlID="q"/></SelectParameters></asp:SqlDataSource>
<asp:GridView ID="grid" runat="server" DataSourceID="list" DataKeyNames="Id" EmptyDataText="No records found.">
<Columns><asp:CommandField ShowSelectButton="true" SelectText="Edit"/></Columns></asp:GridView>
</asp:Content>


