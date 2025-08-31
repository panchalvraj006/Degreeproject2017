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

public partial class Book : System.Web.UI.Page
{
    Random rnumber = new Random();
    Int32 servicecharge, finalprice, totalday;
    string charge, day1;
  
    protected void Page_Load(object sender, EventArgs e)
    {
       
        
        cid.Text = Session["fname"].ToString();

        orderno.Text = rnumber.Next().ToString();

        bookingdate.Text = DateTime.Now.ToString();


        if (days.SelectedIndex == 0)
        {

            totalday = 1;

        }



    charge= (price.SelectedValue.ToString());
        if (scharge.Text == null)
        {
            update();
        }
        else
        {

            update();

        }
    }
    protected void Calendar1_Daybfmer1(object sender, DaybfmerEventArgs e)
    {
        if (e.Day.Date < DateTime.Now.Date)
        {
            e.Day.IsSelectable = false;
            e.Cell.ForeColor = System.Drawing.Color.Gray;
        }
    }
    protected void Calendar1_SelectionChanged(object sender, EventArgs e)
    {
        servicedate.Text = Calendar1.SelectedDate.ToString("dd/MM/yyyy");

        servicecharge = totalday * Convert.ToInt32(charge);
        scharge.Text = servicecharge.ToString();

     
       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        con.Open();
        SqlCommand cmd;

        string a = "INSERT INTO Booking_Info(BookingNo,BookingDate,BookedBy,BookedFor,TotalDays,Address,city,State,MobileNo,CarName,TotalAmount,Description) values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11,@p12)";
        cmd = new SqlCommand(a, con);
        cmd.Parameters.AddWithValue("@p1", orderno.Text);
        cmd.Parameters.AddWithValue("@p2", bookingdate.Text);
        cmd.Parameters.AddWithValue("@p3", Session["fname"].ToString());
        cmd.Parameters.AddWithValue("@p4", name.Text);
        cmd.Parameters.AddWithValue("@p5",days.SelectedValue.ToString() );
        cmd.Parameters.AddWithValue("@p6",address.Text);
        cmd.Parameters.AddWithValue("@p7", city.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p8", state.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p9",Contactno.Text);
        cmd.Parameters.AddWithValue("@p10",sservices.SelectedValue.ToString() );
        cmd.Parameters.AddWithValue("@p11", scharge.Text);
        cmd.Parameters.AddWithValue("@p12", "booking Conform");
     
        cmd.ExecuteNonQuery();
        con.Close();
        Session["orderno"] = orderno.Text;
        Session["bookingdte"] = bookingdate.Text;
        Session["bookedby"] = Session["fname"].ToString();
        Session["carname"] = sservices.SelectedValue.ToString();
        Session["name"] = name.Text;
        Session["address"] = address.Text;
        Session["city"] = city.SelectedValue.ToString();
        Session["state"] = state.SelectedValue.ToString();
        Session["Contactno"] = Contactno.Text;
        Session["servicedate"] = servicedate.Text;
        Session["dayt"] = days.SelectedValue.ToString();
        Session["totalamount"] = scharge.Text;
      

        Response.Redirect("Confrombooking.aspx");
    }


    public void update()
    {
       
    }


}
