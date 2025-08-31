using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;
public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from UserInfo where  MobileNo=@username and Password=@password", con);
        cmd.Parameters.AddWithValue("@username", Email1.Text);
        cmd.Parameters.AddWithValue("@password", password.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();



        da.Fill(dt);

        if (Email1.Text == "admin" && password.Text == "admin")
        {
            Session["fname"] = "Admin";
            Response.Redirect("Admin.aspx");
        }



        else if (dt.Rows.Count > 0)
        {
            Session["Vno"] = dt.Rows[0]["VehicleNo"];
            Session["fname"] = dt.Rows[0]["OwnerName"];
            Session["email"] = dt.Rows[0]["Email"];
            Session["Mobileno"] = dt.Rows[0]["MobileNo"];
            Session["State"] = dt.Rows[0]["State"];
            Session["City"] = dt.Rows[0]["City"];
            Session["Addres"] = dt.Rows[0]["Address"];

            Response.Redirect("User.aspx");
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Invalid Username and Password')</script>");
        }
    }
}