<%@ Page Language="C#" %>
<script runat="server">
 void SignIn(object s, EventArgs e) {
  var r = Db.Row("SELECT Username, PasswordHash FROM Users WHERE Username=@p AND IsActive=1", user.Text.Trim());
  if (r != null && Password.Check(pass.Text, (string)r[1])) FormsAuthentication.RedirectFromLoginPage((string)r[0], false);
  else msg.Text = "Wrong username or password.";
 }
</script>
<!DOCTYPE html>
<html><head runat="server"><title>CUG Tracker System</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#eef2f3;color:#132a30;font:15px/1.45 "IBM Plex Sans","Segoe UI",sans-serif}
input,select,textarea{font:inherit;padding:7px 10px;border:1px solid #cbd8db;border-radius:4px;background:#fff;color:#132a30}
input[type=submit]{background:#e8b23a;border-color:#e8b23a;font-weight:600;cursor:pointer}
.card{max-width:340px;width:92%;margin:12vh auto;background:#fff;border:1px solid #cbd8db;border-top:6px solid #e8b23a;border-radius:6px;padding:24px}
.card h2{margin-top:0;color:#0d4650}.card input{width:100%}body{background:#0d4650}
</style></head>
<body><form runat="server"><div class="card">
<h2>CUG Tracker System</h2>
<p>Username<br/><asp:TextBox ID="user" runat="server"/></p>
<p>Password<br/><asp:TextBox ID="pass" runat="server" TextMode="Password"/></p>
<asp:Button runat="server" Text="Log in" OnClick="SignIn"/>
<p><asp:Label ID="msg" runat="server" ForeColor="Firebrick"/></p>
</div></form></body></html>
