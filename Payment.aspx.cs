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

public partial class User_Confrom : System.Web.UI.Page
{
    string oid,oname;
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from VehicleParkingPaymentInfo where PaymentId=@username ", con);
        cmd.Parameters.AddWithValue("@username", Session["pid"]);       
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();



        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            Random r = new Random();
            lblpaymentId.Text = r.Next().ToString();
            lblpdate.Text = DateTime.Now.ToString();
            lblpAmount.Text ="₹ "+ dt.Rows[0]["ParkingCharge"].ToString();
           
            lblVno.Text = dt.Rows[0]["VehicleNo"].ToString();
            lblcharge.Text = dt.Rows[0]["InTime"].ToString();
            lblChargeFor.Text = dt.Rows[0]["OutTime"].ToString();
            lblCno.Text = dt.Rows[0]["ParkingType"].ToString();
            lblCdate.Text = dt.Rows[0]["ParkingNo"].ToString();
           
          lblofficerName.Text = "DigitalParkingSystem";
            lblCdate.Text = DateTime.Now.ToString();
            lblPlace.Text = dt.Rows[0]["AreaId"].ToString();

        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        
        UpdateStatus();
        
        Session["pid"]=lblpaymentId.Text;
        Session["Amount"]=lblpAmount.Text;
        Response.Redirect("PaymentConfrom.aspx");

    }

    private void UpdateStatus()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("update VehicleParkingPaymentInfo set Status=@p5 where  PaymentId=@username ", con);
        cmd.Parameters.AddWithValue("@username", Session["pid"]);
       
        cmd.Parameters.AddWithValue("@p5", "Paid");
        cmd.ExecuteNonQuery();
        con.Close();
    }
}