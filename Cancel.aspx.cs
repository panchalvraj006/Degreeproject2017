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

public partial class Cancel : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
             SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        con.Open();
        SqlCommand cmd;

        string a = "INSERT INTO Cancel_Info(BookingNo,ReasonForCancel) values(@p1,@p2)";
        cmd = new SqlCommand(a, con);
        cmd.Parameters.AddWithValue("@p1",TextBox1.Text);
        cmd.Parameters.AddWithValue("@p2", TextBox2.Text);


        cmd.ExecuteNonQuery();
        con.Close();

        Session["msg"] = "Your Request For Cancle booking  Confrom Thank You For Using Home Maid.com";

        Response.Redirect("mes.aspx");
    }
}