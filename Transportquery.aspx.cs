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

public partial class Sendquery : System.Web.UI.Page
{
    string id;
    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {



        con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        con.Open();

        SqlCommand cmd = new SqlCommand("select * from Id", con);

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();



        da.Fill(dt);


        Session["id"] = dt.Rows[0]["Id"];
        id = Session["id"].ToString();


        string hname = "Savaari";



        string year = "2016";

        Eid.Text = hname + year + id;

        getinfo();
    
    }
     protected void Button1_Click(object sender, EventArgs e)
    {
       

           // RequestId,Bdate,ServiceName,Email,Fullname,MobileNo,City,Pincode,State,Country,Servicefor,SourceLocation,Destination,Datefor,PaymentMode,DriverName,CarNo,Status
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
            con.Open();
            SqlCommand cmd;

            string a = "INSERT INTO Transportinfo(RequestId,Bdate,ServiceName,Email,Fullname,MobileNo,Address,City,Pincode,State,Country,Servicefor,SourceLocation,Destination,Datefor,PaymentMode,DriverName,CarNo,Status) values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11,@p12,@p13,@p14,@p15,@p16,@p17,@p18,@p19)";
            cmd = new SqlCommand(a, con);
            cmd.Parameters.AddWithValue("@p1", Eid.Text);
            cmd.Parameters.AddWithValue("@p2",DateTime.Now.ToShortDateString());
            cmd.Parameters.AddWithValue("@p3", serviceprovider.SelectedItem.ToString());
            cmd.Parameters.AddWithValue("@p4", email.Text);
            cmd.Parameters.AddWithValue("@p5", fullname.Text);

           

            cmd.Parameters.AddWithValue("@p6", mno.Text);
            cmd.Parameters.AddWithValue("@p7", address.Text);
            cmd.Parameters.AddWithValue("@p8", city.Text);
            cmd.Parameters.AddWithValue("@p9", pincode.Text);
            cmd.Parameters.AddWithValue("@p10", DropDownList2.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p11", DropDownList3.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p12", servicefor.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p13", source.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p14", destination.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p15", date.Text);
            cmd.Parameters.AddWithValue("@p16", pmode.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p17", "Pending");
            cmd.Parameters.AddWithValue("@p18", "Pending");
            cmd.Parameters.AddWithValue("@p19", "Pending");




            cmd.ExecuteNonQuery();
          
            email.Text = "";
            fullname.Text = "";
            mno.Text = "";
            address.Text = "";
            city.Text = "";
          
            increment();
            string message = "Your Query Hasbeen Sent To OldageCare Transport Department";
            ClientScript.RegisterStartupScript(this.GetType(), "Popup", "ShowPopup('" + message + "');", true);


            con.Close();


        
      
      
    }

     public void increment()
     {
         int id1 = Convert.ToInt16(id);
         id1 = id1 + 1;
         SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
         con.Open();
         SqlCommand cmd;

         string a = "update id set Id=@p1";
         cmd = new SqlCommand(a, con);
         cmd.Parameters.AddWithValue("@p1", id1.ToString());

         cmd.ExecuteNonQuery();


         con.Close();


     }


     public void getinfo()
     {
         

             //con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
             //con.Open();
             //string a = "select * from User_Info where Email=@p1"  ;
             //SqlCommand cmd;
             //cmd = new SqlCommand(a, con);
             
             //cmd.Parameters.AddWithValue("@p1", Session["Email"].ToString());
             //SqlDataAdapter da = new SqlDataAdapter(cmd);
             //DataTable dt = new DataTable();



             //da.Fill(dt);

         email.Text = Session["email"].ToString();

             fullname.Text = Session["fname"].ToString();
             mno.Text = Session["Mobileno"].ToString();
             address.Text = Session["Addres"].ToString();
             city.Text = Session["City"].ToString();
         }
       
     protected void serviceprovider_SelectedIndexChanged(object sender, EventArgs e)
     {
         charge.Text = serviceprovider.SelectedValue.ToString();
     }
}