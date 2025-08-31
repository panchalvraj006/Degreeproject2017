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

public partial class PatientRegistration : System.Web.UI.Page
{
    string str;
    SqlConnection cn;
    SqlCommand cmd;
    string id, year, name;
    protected void Page_Load(object sender, EventArgs e)
    {
        cn = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
        cn.Open();

        SqlCommand cmd = new SqlCommand("select * from Id", cn);

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();



        da.Fill(dt);



        id = dt.Rows[0]["Id"].ToString();
        name = "EMP/";
        year = "2017/";
        eno.Text = name + year + id;
      

        
    }
    protected void Button1_Click(object sender, EventArgs e)
    {

        if (addimage.HasFile)
        {
           str = addimage.FileName;


           addimage.PostedFile.SaveAs(Server.MapPath("~/EmpImage/" + str));
           str = "~/EmpImage/" + str.ToString();

        }



    
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
            con.Open();
            SqlCommand cmd;

            string a = "INSERT INTO Empinfo values(@p1,@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11,@p12,@p13)";
            cmd = new SqlCommand(a, con);
            cmd.Parameters.AddWithValue("@p1", eno.Text);
            cmd.Parameters.AddWithValue("@p2", fname.Text);
            cmd.Parameters.AddWithValue("@p3",password.Text);
            cmd.Parameters.AddWithValue("@p4", gender.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p5",emno.Text);
            cmd.Parameters.AddWithValue("@p6",spel.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p7", exp.SelectedValue.ToString());

            cmd.Parameters.AddWithValue("@p8", verify.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p9",workwith.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p10", city.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p11", state.SelectedValue.ToString());
            cmd.Parameters.AddWithValue("@p12", str);

            cmd.Parameters.AddWithValue("@p13", "WorkingWithServiceProvider");
           

            cmd.ExecuteNonQuery();
            increment();
            Response.Redirect("ServiceProviderHome.aspx");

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
}