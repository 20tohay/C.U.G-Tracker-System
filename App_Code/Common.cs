using System; using System.Configuration; using System.Data; using System.Data.SqlClient; using System.Security.Cryptography;
using System.Web.UI; using System.Web.UI.WebControls;
public static class Db {
 public static DataRow Row(string sql, object p = null) {
  using (var a = new SqlDataAdapter(sql, ConfigurationManager.ConnectionStrings["Cug"].ConnectionString)) {
   if (p != null) a.SelectCommand.Parameters.AddWithValue("@p", p);
   var t = new DataTable(); a.Fill(t); return t.Rows.Count == 0 ? null : t.Rows[0];
  }
 }
}
public static class Password {
 public static string Hash(string pw, byte[] salt = null) {
  if (salt == null) { salt = new byte[16]; using (var r = RandomNumberGenerator.Create()) r.GetBytes(salt); }
  var all = new byte[48]; salt.CopyTo(all, 0);
  using (var k = new Rfc2898DeriveBytes(pw, salt, 100000)) k.GetBytes(32).CopyTo(all, 16);
  return Convert.ToBase64String(all);
 }
 public static bool Check(string pw, string stored) {
  var salt = new byte[16]; Array.Copy(Convert.FromBase64String(stored), salt, 16);
  return Hash(pw, salt) == stored;
 }
}
public class CrudPage : Page {
 const string Error = "Not saved. Fill in every required field, avoid duplicates, use a 15-digit IMEI, and give deployed phones a date.";
 protected void Wire(GridView g, DetailsView f, Label msg) {
  g.Columns[0].Visible = f.Visible = !User.IsInRole("Viewer");
  g.SelectedIndexChanged += (s, e) => { msg.Text = ""; f.ChangeMode(DetailsViewMode.Edit); };
  f.ModeChanging += (s, e) => { if (e.CancelingEdit) g.SelectedIndex = -1; };
  f.ItemInserted += (s, e) => {
   if (e.Exception != null) { e.ExceptionHandled = e.KeepInInsertMode = true; msg.Text = Error; }
   else { msg.Text = "Saved."; g.DataBind(); }
  };
  f.ItemUpdated += (s, e) => {
   if (e.Exception != null) { e.ExceptionHandled = e.KeepInEditMode = true; msg.Text = Error; }
   else { msg.Text = "Saved."; g.SelectedIndex = -1; g.DataBind(); }
  };
 }
}
