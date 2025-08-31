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
    SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
      string s1 =  TextBox1.Text;
        
        sc.Open();
        SqlCommand cmd = new SqlCommand("SELECT * FROM Vehicle_Registration WHERE Vehicle_Number=@p1" , sc);
        cmd.Parameters.AddWithValue("@p1", s1.ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables.Count > 0)
        {
           
                lblnd.Text = "";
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
                lblnd.Text = "";
                lblvrn.Text = "";
               
                lblpd.Text = "";
                lblon.Text = "";
                lblcity.Text = "";
                lbladdress.Text = "";
                lblpincode.Text = "";
                lblmn.Text = "";
                lblnd.Text = "NO DATA FOUND";
            }
    
    
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
       intime= DateTime.Now.ToString("HH:mm");
        sc.Open();
        SqlCommand cmd = new SqlCommand("INSERT INTO VehicleParkingInfo VALUES(@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10)", sc);

        cmd.Parameters.AddWithValue("@p2", TextBox1.Text);
        cmd.Parameters.AddWithValue("@p3", intime);
        cmd.Parameters.AddWithValue("@p4", areaid.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p5", parkingNo.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p6", parkingtype.SelectedValue.ToString());
        cmd.Parameters.AddWithValue("@p7", intime);
        cmd.Parameters.AddWithValue("@p8", "0");
        cmd.Parameters.AddWithValue("@p9", "Admin");
        cmd.Parameters.AddWithValue("@p10", "IN");

        cmd.ExecuteNonQuery();
        sc.Close();

   Callupdate();
   ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Vehicle In');window.location.replace('Search.aspx');</script>");
    }

    private void Callupdate()
    {
        SqlCommand cmd = new SqlCommand("update ParkingInfo set Flag=@p1  where ParkingNo=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p1", "1");
        cmd.Parameters.AddWithValue("@p2", parkingNo.SelectedValue.ToString());
        cmd.ExecuteNonQuery();
        sc.Close();

       
    }
}
