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
    SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
   static int a1=0;
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (a1 > 0)
        {
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
            con.Open();
            SqlCommand cmd;
            string a = "INSERT INTO UserInfo values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10)";
            cmd = new SqlCommand(a, con);
            cmd.Parameters.AddWithValue("@p1", txtvno.Text);
            cmd.Parameters.AddWithValue("@p2", ownername.Text);
            cmd.Parameters.AddWithValue("@p3", Password.Text);
            cmd.Parameters.AddWithValue("@p4", email.Text);

            cmd.Parameters.AddWithValue("@p5", mobile.Text);

            cmd.Parameters.AddWithValue("@p6", address.Text);
            cmd.Parameters.AddWithValue("@p7", city.Text);
            cmd.Parameters.AddWithValue("@p8", state.Text);
            cmd.Parameters.AddWithValue("@p9", Pincode.Text);
            cmd.Parameters.AddWithValue("@p10", "Active");
            cmd.ExecuteNonQuery();
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Registration Done With Book For me Parking System'); window.location.replace('Login.aspx');</script>");
          
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Vehicle Not Register With RTO')</script>");
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        string s1 = txtvno.Text;
        
        sc.Open();
        SqlCommand cmd = new SqlCommand("SELECT * FROM Vehicle_Registration WHERE Vehicle_Number=@p1" , sc);
        cmd.Parameters.AddWithValue("@p1", s1.ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable ds = new DataTable();
        da.Fill(ds);
        if (ds.Rows.Count>0)
        {
            a1++;
            Label1.Text = "Vehicle No -" + txtvno.Text + " is Verified";

            ownername.Text = ds.Rows[0]["Ownar_Name"].ToString();
            city.Text = ds.Rows[0]["RCbookNo"].ToString();
            address.Text = ds.Rows[0]["Address"].ToString();
            Pincode.Text = ds.Rows[0]["Pincode"].ToString();
            mobile.Text = ds.Rows[0]["Mobile_No"].ToString();
            Button1.UseSubmitBehavior = true;
            Button1.Text = "Click Here For Registration";
        }

        else
        {
            Button1.UseSubmitBehavior = false;
            Button1.Text = "Sorry Please Contact RTO For Register Vehicle";

        }

      
          

        }
    }
