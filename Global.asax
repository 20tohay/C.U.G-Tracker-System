<%@ Application Language="C#" %>
<script runat="server">
 void Application_PostAuthenticateRequest(object s, EventArgs e) {
  if (Context.User == null || !Context.User.Identity.IsAuthenticated) return;
  var row = Db.Row("SELECT Role FROM Users WHERE Username=@p AND IsActive=1", Context.User.Identity.Name);
  Context.User = row == null
   ? new System.Security.Principal.GenericPrincipal(new System.Security.Principal.GenericIdentity(""), new string[0])
   : new System.Security.Principal.GenericPrincipal(Context.User.Identity, new[] { (string)row[0] });
 }
</script>
