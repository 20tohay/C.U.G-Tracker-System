<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="CrudPage" %>
<script runat="server">
 void Page_Init() { Wire(grid, form, msg); }
 string NewHash() { var t = ((TextBox)form.FindControl("pw")).Text; return t.Length < 8 ? null : Password.Hash(t); }
 protected void Adding(object s, DetailsViewInsertEventArgs e) { e.Values["PasswordHash"] = NewHash(); }
 protected void Changing(object s, DetailsViewUpdateEventArgs e) { e.NewValues["PasswordHash"] = NewHash(); }
</script>
<asp:Content ContentPlaceHolderID="body" runat="server">
<h3>Users</h3>
<asp:Label ID="msg" runat="server"/>
<asp:DetailsView ID="form" runat="server" DataSourceID="one" DataKeyNames="Id" DefaultMode="Insert" AutoGenerateRows="false" AutoGenerateInsertButton="true" AutoGenerateEditButton="true" OnItemInserting="Adding" OnItemUpdating="Changing">
<Fields>
<asp:TemplateField HeaderText="Username"><EditItemTemplate><asp:TextBox ID="c17" runat="server"  Text='<%# Bind("Username") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Full name"><EditItemTemplate><asp:TextBox ID="c18" runat="server"  Text='<%# Bind("FullName") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Email"><EditItemTemplate><asp:TextBox ID="c19" runat="server"  Text='<%# Bind("Email") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Role"><EditItemTemplate><asp:DropDownList ID="c20" runat="server" AppendDataBoundItems="true"  SelectedValue='<%# Bind("Role") %>'><asp:ListItem Value="">Select</asp:ListItem><asp:ListItem>Administrator</asp:ListItem><asp:ListItem>Data entry</asp:ListItem><asp:ListItem>Viewer</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Password"><EditItemTemplate><asp:TextBox ID="pw" runat="server" TextMode="Password"/></EditItemTemplate></asp:TemplateField>
<asp:CheckBoxField DataField="IsActive" HeaderText="Active" InsertVisible="false"/>
</Fields></asp:DetailsView>
<asp:SqlDataSource ID="one" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT * FROM Users WHERE Id=@Id"
 InsertCommand="INSERT Users(Username,FullName,Email,Role,PasswordHash) VALUES(@Username,@FullName,@Email,@Role,@PasswordHash)" UpdateCommand="UPDATE Users SET Username=@Username,FullName=@FullName,Email=@Email,Role=@Role,PasswordHash=COALESCE(@PasswordHash,PasswordHash),IsActive=@IsActive WHERE Id=@Id">
<SelectParameters><asp:ControlParameter Name="Id" ControlID="grid"/></SelectParameters></asp:SqlDataSource>
<p>Search <asp:TextBox ID="q" runat="server"/> <asp:Button runat="server" Text="Search"/></p>
<asp:SqlDataSource ID="list" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" CancelSelectOnNullParameter="false" SelectCommand="SELECT Id,Username,FullName,Email,Role,IsActive FROM Users WHERE @q IS NULL OR Username LIKE '%'+@q+'%' OR FullName LIKE '%'+@q+'%' OR Role LIKE '%'+@q+'%'">
<SelectParameters><asp:ControlParameter Name="q" ControlID="q"/></SelectParameters></asp:SqlDataSource>
<asp:GridView ID="grid" runat="server" DataSourceID="list" DataKeyNames="Id" EmptyDataText="No records found.">
<Columns><asp:CommandField ShowSelectButton="true" SelectText="Edit"/></Columns></asp:GridView>
</asp:Content>


