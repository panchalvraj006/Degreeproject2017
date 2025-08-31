using System;
using System.Collections.Generic;

using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Globalization;
public partial class Contect_Us : System.Web.UI.Page


{
    int a, b, c, d, e, f, g, h, i, j, k, amount;
    Random rn = new Random();
    string areaid1,pcharge,ptype;
    string intime,outtime;
    Double charge, ot, diff, totalcharge, it;
    SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
      
    
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        Random r = new Random();
        Callprice();    
   Callupdate();
   Callupdate2();
   sc.Open();
         Session["pid"] =r.Next();
   SqlCommand cmd = new SqlCommand("INSERT INTO VehicleParkingPaymentInfo VALUES(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11)", sc);
   cmd.Parameters.AddWithValue("@p1", Session["pid"]);
   cmd.Parameters.AddWithValue("@p2", DateTime.Now.ToShortDateString());
   cmd.Parameters.AddWithValue("@p3", areaid.SelectedValue.ToString());
   cmd.Parameters.AddWithValue("@p4", area.SelectedValue.ToString());
   cmd.Parameters.AddWithValue("@p5", location.SelectedValue.ToString() );
   cmd.Parameters.AddWithValue("@p6",parkingNo.SelectedValue.ToString() );
   cmd.Parameters.AddWithValue("@p7", parkingtype.SelectedValue.ToString());
   cmd.Parameters.AddWithValue("@p8", DateTime.Now.ToString("HH:mm"));
   cmd.Parameters.AddWithValue("@p9", Math.Round(totalcharge, 2).ToString());
   cmd.Parameters.AddWithValue("@p10", "Admin");
   cmd.Parameters.AddWithValue("@p11", "NotPaid");

   cmd.ExecuteNonQuery();
   sc.Close();
  
   ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Vehicle OUT');window.location.replace('Payment.aspx');</script>");
    }

    private void Callupdate2()
    {
        SqlCommand cmd = new SqlCommand("update VehicleParkingInfo set Status=@p1,Outtime=@p2,ParkingCharge=@p3  where VehicleNo=@p4 and Status=@p6 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p1", "OUT");
        cmd.Parameters.AddWithValue("@p2", DateTime.Now.ToString("HH:mm"));
        cmd.Parameters.AddWithValue("@p3", Math.Round(totalcharge, 2).ToString());
        cmd.Parameters.AddWithValue("@p4", areaid.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p6", "IN");
        cmd.ExecuteNonQuery();
        sc.Close();
       
    }

    private void Callupdate()
    {
        SqlCommand cmd = new SqlCommand("update ParkingInfo set Flag=@p1  where ParkingNo=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p1", "0");
        cmd.Parameters.AddWithValue("@p2", parkingNo.SelectedValue.ToString());
        cmd.ExecuteNonQuery();
        sc.Close();

       
    }

    private void Callprice()
    {
        SqlCommand cmd = new SqlCommand("select * from VehicleParkingInfo where VehicleNo=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p2", areaid.SelectedValue.ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        sc.Close();

        if (dt.Rows.Count > 0)
        {
           
           
            outtime = DateTime.Now.ToString("HH:mm");

string intime1 =(dt.Rows[0]["InTime"].ToString());
//it = Convert.ToDouble(intime1);


DateTime dt1 = Convert.ToDateTime(intime1);
DateTime dt2 = Convert.ToDateTime(outtime);
TimeSpan ts = dt2.Subtract(dt1);
        areaid1=dt.Rows[0]["AreaId"].ToString();
      ptype =dt.Rows[0]["ParkingType"].ToString();
      findcharge();

      charge = Convert.ToDouble(pcharge);

   //  ot = Convert.ToDouble(ts);
    //  diff = ot - it;
      totalcharge = charge * (ts.TotalMinutes/60);

      Label1.Text =Math.Round(totalcharge,2).ToString();


        }

    }

    private void findcharge()
    {
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where AreaId=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p2", areaid1);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        sc.Close();

        if (dt.Rows.Count > 0)
        {
            if (dt.Rows[0]["ParkingType"].ToString() == ptype)
            {
                pcharge = dt.Rows[0]["ParkingCharge"].ToString();
             
            }

        }

    }
}
