using System;
using System.Collections.Generic;

using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
public partial class Contect_Us : System.Web.UI.Page
{
   
    int a, b, c, d, e, f, g, h, i, j, k, amount;
    Random rn = new Random();
   string intime;
    string s, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10;
    DateTime end, start;
    SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {
        Session["DateNow"] = DateTime.Now;
        intime = DateTime.Now.ToString("HH:mm");
        end =Convert.ToDateTime("20:9");
        start = Convert.ToDateTime(intime);
        var result = (int)end.Subtract(start).TotalMinutes;
        //if (result <=-1)
        //{
        //    //Callupdate();
        //    CallOutupdate();
        //    ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert(' Found " + result + "');window.location.replace('user.aspx');</script>");

        //}

        //else
        //{
        //    ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert(' Found " + result + "');window.location.replace('user.aspx');</script>");
        //}

        sc.Open();
        SqlCommand cmd = new SqlCommand("SELECT * FROM Vehicle_Registration WHERE Vehicle_Number=@p1", sc);
        cmd.Parameters.AddWithValue("@p1", Session["Vno"]);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        sc.Close();
        if (ds.Tables.Count > 0)
        {  
   
         
           lblvrn.Text = ds.Tables[0].Rows[0]["Vehicle_Number"].ToString();

            lblpd.Text = ds.Tables[0].Rows[0]["Purchase_Date"].ToString();
            Image1.ImageUrl = ds.Tables[0].Rows[0]["User_Passport_Photo"].ToString();
            Image2.ImageUrl = ds.Tables[0].Rows[0]["VehiclePhoto"].ToString();
            lblon.Text = ds.Tables[0].Rows[0]["Ownar_Name"].ToString();
            lblcity.Text = ds.Tables[0].Rows[0]["RCbookNo"].ToString();
            lbladdress.Text = ds.Tables[0].Rows[0]["Address"].ToString();
            lblpincode.Text = ds.Tables[0].Rows[0]["Pincode"].ToString();
            lblmn.Text = ds.Tables[0].Rows[0]["Mobile_No"].ToString();

            Session["name"] = lblon.Text;
            Session["vno"] = lblvrn.Text;

        }

        else
        {
            Image1.ImageUrl = "";
          
            lblvrn.Text = "";

            lblpd.Text = "";
            lblon.Text = "";
            lblcity.Text = "";
            lbladdress.Text = "";
            lblpincode.Text = "";
            lblmn.Text = "";
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('No Record Found ');window.location.replace('user.aspx');</script>");
        }
    
       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
     
    
    }
   
    String intforbook;
    string intforoutbook;
    protected void Button2_Click(object sender, EventArgs e)
    {
       intforbook=DropDownList1.SelectedValue.ToString()+":"+DropDownList2.SelectedValue.ToString();

       intforoutbook = DropDownList3.SelectedValue.ToString() + ":" + DropDownList4.SelectedValue.ToString();
        
       

        checktime();

        if (a == 1)
        {

            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Booking Not Possible Parking No Is Already booked For Time you Selected " + parkingNo.SelectedValue.ToString() + " ');window.location.replace('');</script>");
          
        }

        else
        {
           

            Callprice();
            sc.Open();
            SqlCommand cmd = new SqlCommand("INSERT INTO VehicleParkingInfo VALUES(@p2,@p200,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10)", sc);

            cmd.Parameters.AddWithValue("@p2", Session["Vno"]);
            cmd.Parameters.AddWithValue("@p200", DateTime.Now);
            cmd.Parameters.AddWithValue("@p3", intforbook);
            cmd.Parameters.AddWithValue("@p4", areaid.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p5", parkingNo.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p6", parkingtype.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p7", intforoutbook);
            cmd.Parameters.AddWithValue("@p8", Math.Round(totalcharge, 2).ToString());
            cmd.Parameters.AddWithValue("@p9", Session["fname"]);
            cmd.Parameters.AddWithValue("@p10", "Booked");

            cmd.ExecuteNonQuery();
            sc.Close();
        
        
        }

  // Callupdate();
        
  
    }

    private void checktime()
    {
        DateTime date = DateTime.Now;
        var date1 = date.Date;
        sc.Open();
        SqlCommand cmd = new SqlCommand("select * from VehicleParkingInfo  where InTime between  @p1 and @p2 and ParkingNo=@p5  and BookingDate=@p6 ", sc);

        cmd.Parameters.AddWithValue("@p1", intforbook);
        cmd.Parameters.AddWithValue("@p2", intforoutbook);
       
        cmd.Parameters.AddWithValue("@p5", parkingNo.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p6", date1.ToString("yyyy-MM-dd"));

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable ds = new DataTable();
        da.Fill(ds);
        sc.Close();

        if (ds.Rows.Count > 0)
        {
            a = 1;
        }
        else

        {
            a = 0;
        }


    }
   
   
    string areaid1, pcharge, ptype;
   
    Double charge, ot, diff, totalcharge, it;
      private void Callprice()
    {
        

            DateTime dt1 = Convert.ToDateTime(intforbook);
            DateTime dt2 = Convert.ToDateTime(intforoutbook);
            TimeSpan ts = dt2.Subtract(dt1);
           
            findcharge();

            charge = Convert.ToDouble(pcharge);

            //  ot = Convert.ToDouble(ts);
            //  diff = ot - it;
            totalcharge = charge * (ts.TotalMinutes/60);

            Label1.Text = Math.Round(totalcharge, 2).ToString();

            Random r = new Random();
           
         
            sc.Open();
            Session["pid"] = r.Next();
            SqlCommand cmd = new SqlCommand("INSERT INTO VehicleParkingPaymentInfo VALUES(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11)", sc);
            cmd.Parameters.AddWithValue("@p1", Session["pid"]);
            cmd.Parameters.AddWithValue("@p2", DateTime.Now.ToShortDateString());
            cmd.Parameters.AddWithValue("@p3", lblvrn.Text);
            cmd.Parameters.AddWithValue("@p4", intforbook);
            cmd.Parameters.AddWithValue("@p5", location.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p6", parkingNo.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p7", parkingtype.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p8", intforoutbook);
            cmd.Parameters.AddWithValue("@p9", Math.Round(totalcharge, 2).ToString());
            cmd.Parameters.AddWithValue("@p10", Session["fname"]);
            cmd.Parameters.AddWithValue("@p11", "NotPaid");

            cmd.ExecuteNonQuery();
            sc.Close();

            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Vehicle OUT');window.location.replace('Payment.aspx');</script>");


       

    }

    private void findcharge()
    {
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where AreaId=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p2", areaid.SelectedValue.ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        sc.Close();

        if (dt.Rows.Count > 0)
        {
            if (dt.Rows[0]["ParkingType"].ToString() == parkingtype.SelectedValue.ToString())
            {
                pcharge = dt.Rows[0]["ParkingCharge"].ToString();

            }

        }

    }








}






