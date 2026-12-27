<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="CrudPage" %>
<script runat="server">
 void Page_Init() { Wire(grid, form, msg); }
</script>
<asp:Content ContentPlaceHolderID="body" runat="server">
<h3>Phones</h3>
<asp:Label ID="msg" runat="server"/>
<asp:SqlDataSource ID="custs" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT Id,Name FROM Customers ORDER BY Name"/>
<asp:SqlDataSource ID="procs" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT Id,Name FROM Processes ORDER BY Name"/>
<asp:DetailsView ID="form" runat="server" DataSourceID="one" DataKeyNames="Id" DefaultMode="Insert" AutoGenerateRows="false" AutoGenerateInsertButton="true" AutoGenerateEditButton="true" >
<Fields>
<asp:TemplateField HeaderText="IMEI"><EditItemTemplate><asp:TextBox ID="c6" runat="server" MaxLength="15" Text='<%# Bind("Imei") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Telephone"><EditItemTemplate><asp:TextBox ID="c7" runat="server"  Text='<%# Bind("Telephone") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Device name"><EditItemTemplate><asp:TextBox ID="c8" runat="server"  Text='<%# Bind("DeviceName") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Device type"><EditItemTemplate><asp:DropDownList ID="c9" runat="server" AppendDataBoundItems="true"  SelectedValue='<%# Bind("DeviceType") %>'><asp:ListItem Value="">Select</asp:ListItem><asp:ListItem>Smartphone</asp:ListItem><asp:ListItem>Basic phone</asp:ListItem><asp:ListItem>Tablet</asp:ListItem><asp:ListItem>Modem</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Customer"><EditItemTemplate><asp:DropDownList ID="c10" runat="server" AppendDataBoundItems="true" DataSourceID="custs" DataTextField="Name" DataValueField="Id" SelectedValue='<%# Bind("CustomerId") %>'><asp:ListItem Value="">Select</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Request date"><EditItemTemplate><asp:TextBox ID="c11" runat="server" TextMode="Date" Text='<%# Bind("RequestedOn","{0:yyyy-MM-dd}") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Deployment date"><EditItemTemplate><asp:TextBox ID="c12" runat="server" TextMode="Date" Text='<%# Bind("DeployedOn","{0:yyyy-MM-dd}") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Status"><EditItemTemplate><asp:DropDownList ID="c13" runat="server" AppendDataBoundItems="true"  SelectedValue='<%# Bind("Status") %>'><asp:ListItem Value="">Select</asp:ListItem><asp:ListItem>Pending</asp:ListItem><asp:ListItem>Deployed</asp:ListItem><asp:ListItem>In repair</asp:ListItem><asp:ListItem>Returned</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Process"><EditItemTemplate><asp:DropDownList ID="c14" runat="server" AppendDataBoundItems="true" DataSourceID="procs" DataTextField="Name" DataValueField="Id" SelectedValue='<%# Bind("ProcessId") %>'><asp:ListItem Value="">Select</asp:ListItem></asp:DropDownList></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Issue"><EditItemTemplate><asp:TextBox ID="c15" runat="server"  Text='<%# Bind("Issue") %>'/></EditItemTemplate></asp:TemplateField>
<asp:TemplateField HeaderText="Comment"><EditItemTemplate><asp:TextBox ID="c16" runat="server" TextMode="MultiLine" Text='<%# Bind("Comment") %>'/></EditItemTemplate></asp:TemplateField>
</Fields></asp:DetailsView>
<asp:SqlDataSource ID="one" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" SelectCommand="SELECT * FROM Phones WHERE Id=@Id"
 InsertCommand="INSERT Phones(Imei,Telephone,DeviceName,DeviceType,CustomerId,RequestedOn,DeployedOn,Status,ProcessId,Issue,Comment) VALUES(@Imei,@Telephone,@DeviceName,@DeviceType,@CustomerId,@RequestedOn,@DeployedOn,@Status,@ProcessId,@Issue,@Comment)" UpdateCommand="UPDATE Phones SET Imei=@Imei,Telephone=@Telephone,DeviceName=@DeviceName,DeviceType=@DeviceType,CustomerId=@CustomerId,RequestedOn=@RequestedOn,DeployedOn=@DeployedOn,Status=@Status,ProcessId=@ProcessId,Issue=@Issue,Comment=@Comment WHERE Id=@Id">
<SelectParameters><asp:ControlParameter Name="Id" ControlID="grid"/></SelectParameters></asp:SqlDataSource>
<p>Search <asp:TextBox ID="q" runat="server"/> <asp:Button runat="server" Text="Search"/></p>
<asp:SqlDataSource ID="list" runat="server" ConnectionString="<%$ ConnectionStrings:Cug %>" CancelSelectOnNullParameter="false" SelectCommand="SELECT p.Id,p.Imei,p.Telephone,c.Name AS Customer,d.Name AS Department,p.DeviceType,r.Name AS Process,p.Status FROM Phones p JOIN Customers c ON c.Id=p.CustomerId JOIN Departments d ON d.Id=c.DeptId JOIN Processes r ON r.Id=p.ProcessId WHERE @q IS NULL OR p.Imei LIKE '%'+@q+'%' OR c.Name LIKE '%'+@q+'%' OR d.Name LIKE '%'+@q+'%' OR p.DeviceType LIKE '%'+@q+'%' OR r.Name LIKE '%'+@q+'%' OR p.Status LIKE '%'+@q+'%'">
<SelectParameters><asp:ControlParameter Name="q" ControlID="q"/></SelectParameters></asp:SqlDataSource>
<asp:GridView ID="grid" runat="server" DataSourceID="list" DataKeyNames="Id" EmptyDataText="No records found.">
<Columns><asp:CommandField ShowSelectButton="true" SelectText="Edit"/></Columns></asp:GridView>
</asp:Content>


