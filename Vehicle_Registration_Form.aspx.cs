using System;
using System.Collections.Generic;

using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Dealer_Vehicle_Registration_Form : System.Web.UI.Page
{
    string s, s2;
    Int64 s1;
    SqlConnection sc ;
    //= new SqlConnection(ConfigurationManager.ConnectionStrings["dbcon"].ToString());
    SqlCommand cmd;
    SqlDataAdapter sda;
    DataTable dt;


    protected void Page_Load(object sender, EventArgs e)
    {
    //    lbl_purchase_date.Text = DateTime.Now.ToShortDateString();
    //    if (Session["Dealer Id"] != null && Session["Dealer Name"] != null && Session["Dealer Office Address"] != null && Session["Dealer Show Room"] != null && Session["Dealer Sign Image"] != null)
    //    {
    //        lbldealer_code_number.Text = Session["Dealer Id"].ToString();
    //        lbldealer_name.Text = Session["Dealer Name"].ToString();
    //        lbldealer_address.Text = Session["Dealer Office Address"].ToString();
    //        txtbov.Text = Session["Dealer Show Room"].ToString();
    //      // Label3.Text = Session["Dealer Sign Image"].ToString();
    //        if (ddlrstate.Text == "--Select--")
    //        {
    //            txtvrn.Text = "";
    //            Label2.Text = "";
    //        }
    //        else
    //        {
    //            Label2.Text = "Number Is genrated";
    //            create();

    //        }

    //    }
    //    else
    //    {
    //        Response.Redirect("../User/Dealer_Login.aspx");
      //  }
    }
    protected void ddlrstate_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlrstate.Text == "--Select--")
        {
          
            Label2.Text = "";
        }
        else
        {
            Label2.Text = "Number Is genrated";
           
           
        }
    }
   
    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["dbcon"].ToString());
        Random rcbooknumber = new Random();
        string s1 = "~/UserRegistrationPhoto/~" + FileUpload1.FileName;
        FileUpload1.SaveAs(Server.MapPath(s1));
        string s2 = "~/UserRegistrationPhoto/~" + FileUpload2.FileName;
        FileUpload2.SaveAs(Server.MapPath(s2));

        if (ddlcity.Text != "--Select--" && ddlcov.Text != "--Select--" && ddlft.Text != "--Select--" && ddlnoc.Text != "--Select--" && ddlsc.Text != "--Select--" && ddlstate.Text != "--Select--" && ddltm.Text != "--Select--" && ddltob.Text != "--Select--" && ddlvt.Text != "--Select--")
        {
            sc.Open();
            SqlCommand cmd = new SqlCommand("INSERT INTO Vehicle_Registration(Purchase_Date,Ownar_Name,Date_Of_Birth,User_Passport_Photo,State,City,Address,Pincode,Mobile_No,Phone_No,Vehicle_Type,Brand_Of_Vehicle,Class_Of_Vehicle,The_Motor,Type_Of_Body,Type_Of_Vehicle,Month_And_Year_Of_Manufacture,Number_Of_Cylinder,Hourse_Of_Power,Chassis_Number,Engine_Number,Seating_Capacity,Fuel_Type,Color_Of_Body,Insurance_Company,Vehicle_Number,Second_Hand_User_Id,Registration_City,RCbookNo,VehiclePhoto) VALUES(@p2,@p3,@p4,@p5,@p6,@p7,@p8,@p9,@p10,@p11,@p12,@p13,@p14,@p15,@p16,@p17,@p18,@p19,@p20,@p21,@p22,@p23,@p24,@p25,@p26,@p27,@p28,@p29,@p30,@p31)", sc);

            cmd.Parameters.AddWithValue("@p2", txtPdate.Text);
            cmd.Parameters.AddWithValue("@p3", txton.Text);
            cmd.Parameters.AddWithValue("@p4",txtOwnerDob.Text);
            cmd.Parameters.AddWithValue("@p5", s1);
            cmd.Parameters.AddWithValue("@p6", ddlrstate.SelectedValue);
            cmd.Parameters.AddWithValue("@p7", ddlcity.SelectedValue);
            cmd.Parameters.AddWithValue("@p8", txtaddess.Text);
            cmd.Parameters.AddWithValue("@p9", txtpincode.Text);
            cmd.Parameters.AddWithValue("@p10", txtmn.Text);
            cmd.Parameters.AddWithValue("@p11", txtpn.Text);
            cmd.Parameters.AddWithValue("@p12", ddlvt.SelectedValue);
            cmd.Parameters.AddWithValue("@p13", txtbov.Text);
            cmd.Parameters.AddWithValue("@p14", ddlcov.SelectedValue);
            cmd.Parameters.AddWithValue("@p15", ddltm.SelectedValue);
            cmd.Parameters.AddWithValue("@p16", ddltob.SelectedValue);
            cmd.Parameters.AddWithValue("@p17", ddltov.SelectedValue);
            cmd.Parameters.AddWithValue("@p18", txtmayom.Text);
            cmd.Parameters.AddWithValue("@p19", ddlnoc.SelectedValue);
            cmd.Parameters.AddWithValue("@p20", txthp.Text);
            cmd.Parameters.AddWithValue("@p21", txtcn.Text);
            cmd.Parameters.AddWithValue("@p22", txten.Text);
            cmd.Parameters.AddWithValue("@p23", ddlsc.SelectedValue);
            cmd.Parameters.AddWithValue("@p24", ddlft.SelectedValue);
            cmd.Parameters.AddWithValue("@p25", txtcob.Text);
            cmd.Parameters.AddWithValue("@p26", txtic.Text);
            cmd.Parameters.AddWithValue("@p27", txtVno.Text);
            cmd.Parameters.AddWithValue("@p28", txtrcbook.Text);
            cmd.Parameters.AddWithValue("@p29", ddlstate.SelectedValue);
            cmd.Parameters.AddWithValue("@p30", txtrcbook.Text);
            cmd.Parameters.AddWithValue("@p31", s2);
            cmd.ExecuteNonQuery();
            sc.Close();
           
            Response.Redirect("Make R.C.Book.aspx?id=" + txtcn.Text);
        }
        else
        {
            Label1.Text = "Please Select All (--Select--) Fields";
        }
    }
   
    protected void btncancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Dealer/Dearel_Home.aspx");
    }
    protected void ddlcov_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (txtbov.Text == "HONDA")
        {
            if (ddlcov.SelectedIndex == 1)
            {
                ddltov.Items.Clear();
            }
            if (ddlcov.SelectedIndex == 2)
            {
                ddltov.Items.Clear();
                ddltov.Items.Add("--Select--");
                ddltov.Items.Add("Shine");
                ddltov.Items.Add("CBR");
                ddltov.Items.Add("Unicon");
            }
            if (ddlcov.SelectedIndex == 3)
            {
                ddltov.Items.Clear();
                ddltov.Items.Add("--Select--");
                ddltov.Items.Add("Honda City");
                ddltov.Items.Add("Brio");
            }
        }
        if (txtbov.Text == "Maruti Suzuki")
        {
            if (ddlcov.SelectedIndex == 1)
            {
                ddltov.Items.Clear();
                ddltov.Items.Add("--Select--");
                ddltov.Items.Add("Access");
                ddltov.Items.Add("Swiss");
            }
            if (ddlcov.SelectedIndex == 2)
            {
                ddltov.Items.Clear();
            }
            if (ddlcov.SelectedIndex == 3)
            {
                ddltov.Items.Clear();
                ddltov.Items.Add("--Select--");
                ddltov.Items.Add("Alto");
                ddltov.Items.Add("Swift");
            }
        }
    }
    protected void ddlvt_TextChanged(object sender, EventArgs e)
    {
   
    }

    protected void txtshui_TextChanged(object sender, EventArgs e)
    {
       
    }

    
}
