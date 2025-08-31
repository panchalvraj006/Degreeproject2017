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
        
        

    
    
    
    }
     protected void Button1_Click(object sender, EventArgs e)
    {
        update();

      
    }

     public void update()
     {
        
         SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
         con.Open();
         SqlCommand cmd;

         string a = "update Transportinfo  set DriverName=@p1 , CarNo=@p2,Status=@p3 where RequestId=@p4" ;
         cmd = new SqlCommand(a, con);
         cmd.Parameters.AddWithValue("@p4", rid.SelectedValue.ToString());
         cmd.Parameters.AddWithValue("@p1", DropDownList1.SelectedValue.ToString());
         cmd.Parameters.AddWithValue("@p2", DropDownList2.SelectedValue.ToString());
         cmd.Parameters.AddWithValue("@p3", "Conform");
         cmd.ExecuteNonQuery();
         string message = "RequestApproved";
         ClientScript.RegisterStartupScript(this.GetType(), "Popup", "ShowPopup('" + message + "');", true);

         con.Close();
         Response.Redirect("Admin.aspx");

     }
     protected void Button2_Click(object sender, EventArgs e)
     {
         con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
         con.Open();
         String a="select * from Transportinfo where RequestId=@p1";
         SqlCommand cmd = new SqlCommand();
         cmd = new SqlCommand(a, con);
         cmd.Parameters.AddWithValue("@p1", rid.SelectedValue.ToString());
         SqlDataAdapter da = new SqlDataAdapter(cmd);
         DataTable dt = new DataTable();



         da.Fill(dt);


         if (dt.Rows.Count > 0)
         {

             spn.Text = dt.Rows[0]["ServiceName"].ToString();
             email.Text= dt.Rows[0]["Email"].ToString();
             fullname.Text = dt.Rows[0]["Fullname"].ToString();
             mno.Text = dt.Rows[0]["MobileNo"].ToString();
             address.Text = dt.Rows[0]["Address"].ToString();
             city.Text = dt.Rows[0]["City"].ToString();
             pincode.Text = dt.Rows[0]["Pincode"].ToString();
             state.Text = dt.Rows[0]["State"].ToString();
             contry.Text = dt.Rows[0]["Country"].ToString();
             selectservicefor.Text = dt.Rows[0]["Servicefor"].ToString();
             slocation.Text = dt.Rows[0]["SourceLocation"].ToString();
             dlocation.Text = dt.Rows[0]["Destination"].ToString();
             date.Text = dt.Rows[0]["Datefor"].ToString();
             pmode.Text = dt.Rows[0]["PaymentMode"].ToString();





         }

         else
         {
             ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('No Record Found')</script>");


         }


     }
}