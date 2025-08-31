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

public partial class Confrombooking : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        orderno.Text = Session["orderno"].ToString();
        bookingdate.Text = Session["bookingdte"].ToString();
        ss.Text = Session["carname"].ToString();
       
       
        uname.Text = Session["name"].ToString();
        address.Text = Session["address"].ToString();
        city.Text = Session["city"].ToString();
        state.Text = Session["state"].ToString();
        mno.Text = Session["Contactno"].ToString();
        sd.Text = Session["servicedate"].ToString();
        sfor.Text = Session["dayt"].ToString();
        scharge.Text = Session["totalamount"].ToString();
       sid.Text = Session["fname"].ToString();


        if (DropDownList3.SelectedIndex == 1)
        {
            TextBox1.ReadOnly = true;
            Session["pstatus"] = "Not Confrom";
        }


        else if (DropDownList3.SelectedIndex == 3)
        {
            TextBox1.ReadOnly = true;
            Session["pstatus"] = "Not Confrom";
        }

        else
        {
            TextBox1.ReadOnly = false;
            Session["pstatus"] = "Confrom";
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        con.Open();
        SqlCommand cmd;

        string a = "INSERT INTO Payment_Info(BookingNo,BookingDate,BookBy,Carname,Totaldays,Totalamount,Payby,Cardnumber,status) values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9)";
        cmd = new SqlCommand(a, con);
        cmd.Parameters.AddWithValue("@p1", orderno.Text);
        cmd.Parameters.AddWithValue("@p2", bookingdate.Text);
        cmd.Parameters.AddWithValue("@p3", Session["fname"].ToString());
        cmd.Parameters.AddWithValue("@p4", ss.Text);
        cmd.Parameters.AddWithValue("@p5", sd.Text);
        cmd.Parameters.AddWithValue("@p6", scharge.Text);
        cmd.Parameters.AddWithValue("@p7", DropDownList3.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p8", TextBox1.Text);
        cmd.Parameters.AddWithValue("@p9", Session["pstatus"].ToString());
     

        cmd.ExecuteNonQuery();
        con.Close();

        Session["msg"] = "Your  Booking Is Confrom Thank You For Using savrri.com";

        Response.Redirect("mes.aspx");
    }
}