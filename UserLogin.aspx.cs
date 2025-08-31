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

public partial class Default2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        //SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        //con.Open();
        //SqlCommand cmd;

        //string a = "INSERT INTO UserInfo values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10)";
        //cmd = new SqlCommand(a, con);
        //cmd.Parameters.AddWithValue("@p1", carno.Text);
        //cmd.Parameters.AddWithValue("@p2", ownername.Text);
        //cmd.Parameters.AddWithValue("@p3", Password.Text);
        //cmd.Parameters.AddWithValue("@p4", email.Text);

        //cmd.Parameters.AddWithValue("@p5", mobile.Text);


        //cmd.Parameters.AddWithValue("@p6", address.Text);
        //cmd.Parameters.AddWithValue("@p7", city.Text);
        //cmd.Parameters.AddWithValue("@p8", state.Text);
        //cmd.Parameters.AddWithValue("@p9", Pincode.Text);
        //cmd.Parameters.AddWithValue("@p10", "Active");
        //cmd.ExecuteNonQuery();
        //ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Registration Done')</script>");
        //Response.Redirect("Login.aspx");
    }
    protected void LoginButton_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from UserInfo where  VehicleNo=@username or MobileNo=@p1 and Password=@password", con);
        cmd.Parameters.AddWithValue("@username",UserName.Text);
        cmd.Parameters.AddWithValue("@p1", UserName.Text);
        cmd.Parameters.AddWithValue("@password", Password.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();



        da.Fill(dt);
       if (dt.Rows.Count > 0)
        {

            Session["Vno"] = dt.Rows[0]["VehicleNo"];
            Session["fname"] = dt.Rows[0]["OwnerName"];
            Session["MobileNo"] = dt.Rows[0]["MobileNo"];
            Session["Address"] = dt.Rows[0]["Address"];

            Session["city"] = dt.Rows[0]["City"];
            Session["State"] = dt.Rows[0]["State"];


            Response.Redirect("UserHome.aspx");
           

           
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Invalid Username and Password')</script>");
        }
    
    
    }
}