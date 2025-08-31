using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class Default2 : System.Web.UI.Page
{          SqlDataReader rdr = null;
    protected void Page_Load(object sender, EventArgs e)
{
     findupdatelabel();
    
    Label43.Text = "A1";
    Label44.Text = "Alkapuri";
    Response.AddHeader("REFRESH", "1;URL=PublicView.aspx");
    findcount();
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo ", con);

        rdr = cmd.ExecuteReader();
        while (rdr.Read())
        {
            if (rdr["ParkingNo"].ToString() == "1" && rdr["Flag"].ToString() == "0")
               {
                Image1.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "1" && rdr["Flag"].ToString() == "1")
            {
                Image1.ImageUrl = ("Styles/FR.png");
            }
            if (rdr["ParkingNo"].ToString() == "2" && rdr["Flag"].ToString() == "0")
            {
                Image13.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "2" && rdr["Flag"].ToString() == "1")
            {
                Image13.ImageUrl = ("Styles/FR.png");
            }

            if (rdr["ParkingNo"].ToString() == "3" && rdr["Flag"].ToString() == "0")
            {
                Image25.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "3" && rdr["Flag"].ToString() == "1")
            {
                Image25.ImageUrl = ("Styles/FR.png");
            }

            if (rdr["ParkingNo"].ToString() == "4" && rdr["Flag"].ToString() == "0")
            {
                Image37.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "4" && rdr["Flag"].ToString() == "1")
            {
                Image37.ImageUrl = ("Styles/FR.png");
            }

            if (rdr["ParkingNo"].ToString() == "5" && rdr["Flag"].ToString() == "0")
            {
                Image49.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "5" && rdr["Flag"].ToString() == "1")
            {
                Image49.ImageUrl = ("Styles/FR.png");
            }

            if (rdr["ParkingNo"].ToString() == "6" && rdr["Flag"].ToString() == "0")
            {
                Image61.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "6" && rdr["Flag"].ToString() == "1")
            {
                Image61.ImageUrl = ("Styles/FR.png");
            }

            if (rdr["ParkingNo"].ToString() == "7" && rdr["Flag"].ToString() == "0")
            {
                Image3.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "7" && rdr["Flag"].ToString() == "1")
            {
                Image3.ImageUrl = ("Styles/R.png");
            }

            if (rdr["ParkingNo"].ToString() == "8" && rdr["Flag"].ToString() == "0")
            {
                Image15.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "8" && rdr["Flag"].ToString() == "1")
            {
                Image15.ImageUrl = ("Styles/R.png");
            }

            if (rdr["ParkingNo"].ToString() == "9" && rdr["Flag"].ToString() == "0")
            {
                Image27.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "9" && rdr["Flag"].ToString() == "1")
            {
                Image27.ImageUrl = ("Styles/R.png");
            }

            if (rdr["ParkingNo"].ToString() == "10" && rdr["Flag"].ToString() == "0")
            {
                Image39.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "10" && rdr["Flag"].ToString() == "1")
            {
                Image39.ImageUrl = ("Styles/R.png");
            }

            if (rdr["ParkingNo"].ToString() == "11" && rdr["Flag"].ToString() == "0")
            {
                Image51.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "11" && rdr["Flag"].ToString() == "1")
            {
                Image51.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "12" && rdr["Flag"].ToString() == "0")
            {
                Image63.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "12" && rdr["Flag"].ToString() == "1")
            {
                Image63.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "13" && rdr["Flag"].ToString() == "0")
            {
                Image5.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "13" && rdr["Flag"].ToString() == "1")
            {
                Image5.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "14" && rdr["Flag"].ToString() == "0")
            {
                Image16.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "14" && rdr["Flag"].ToString() == "1")
            {
                Image16.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "15" && rdr["Flag"].ToString() == "0")
            {
                Image28.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "15" && rdr["Flag"].ToString() == "1")
            {
                Image28.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "16" && rdr["Flag"].ToString() == "0")
            {
                Image40.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "16" && rdr["Flag"].ToString() == "1")
            {
                Image40.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "17" && rdr["Flag"].ToString() == "0")
            {
                Image52.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "17" && rdr["Flag"].ToString() == "1")
            {
                Image52.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "18" && rdr["Flag"].ToString() == "0")
            {
                Image64.ImageUrl = ("Styles/FG.png");
            }
            if (rdr["ParkingNo"].ToString() == "18" && rdr["Flag"].ToString() == "1")
            {
                Image64.ImageUrl = ("Styles/FR.png");
            }


            if (rdr["ParkingNo"].ToString() == "19" && rdr["Flag"].ToString() == "0")
            {
                Image4.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "19" && rdr["Flag"].ToString() == "1")
            {
                Image4.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "20" && rdr["Flag"].ToString() == "0")
            {
                Image18.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "20" && rdr["Flag"].ToString() == "1")
            {
                Image18.ImageUrl = ("Styles/R.png");
            }

            if (rdr["ParkingNo"].ToString() == "21" && rdr["Flag"].ToString() == "0")
            {
                Image30.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "21" && rdr["Flag"].ToString() == "1")
            {
                Image30.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "22" && rdr["Flag"].ToString() == "0")
            {
                Image42.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "22" && rdr["Flag"].ToString() == "1")
            {
                Image42.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "23" && rdr["Flag"].ToString() == "0")
            {
                Image54.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "23" && rdr["Flag"].ToString() == "1")
            {
                Image54.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "24" && rdr["Flag"].ToString() == "0")
            {
                Image66.ImageUrl = ("Styles/G.png");
            }
            if (rdr["ParkingNo"].ToString() == "24" && rdr["Flag"].ToString() == "1")
            {
                Image66.ImageUrl = ("Styles/R.png");
            }


            if (rdr["ParkingNo"].ToString() == "25" && rdr["Flag"].ToString() == "0")
            {
                Image9.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "25" && rdr["Flag"].ToString() == "1")
            {
                Image9.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "26" && rdr["Flag"].ToString() == "0")
            {
                Image21.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "26" && rdr["Flag"].ToString() == "1")
            {
                Image21.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "27" && rdr["Flag"].ToString() == "0")
            {
                Image33.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "27" && rdr["Flag"].ToString() == "1")
            {
                Image33.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "28" && rdr["Flag"].ToString() == "0")
            {
                Image45.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "28" && rdr["Flag"].ToString() == "1")
            {
                Image45.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "29" && rdr["Flag"].ToString() == "0")
            {
                Image57.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "29" && rdr["Flag"].ToString() == "1")
            {
                Image57.ImageUrl = ("Styles/RBR.png");
            }



            if (rdr["ParkingNo"].ToString() == "30" && rdr["Flag"].ToString() == "0")
            {
                Image69.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "30" && rdr["Flag"].ToString() == "1")
            {
                Image69.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "31" && rdr["Flag"].ToString() == "0")
            {
                Image11.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "31" && rdr["Flag"].ToString() == "1")
            {
                Image11.ImageUrl = ("Styles/RBR.png");
            }

            if (rdr["ParkingNo"].ToString() == "32" && rdr["Flag"].ToString() == "0")
            {
                Image23.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "32" && rdr["Flag"].ToString() == "1")
            {
                Image23.ImageUrl = ("Styles/RBR.png");
            }


            if (rdr["ParkingNo"].ToString() == "33" && rdr["Flag"].ToString() == "0")
            {
                Image35.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "33" && rdr["Flag"].ToString() == "1")
            {
                Image35.ImageUrl = ("Styles/RBR.png");
            }

            if (rdr["ParkingNo"].ToString() == "34" && rdr["Flag"].ToString() == "0")
            {
                Image47.ImageUrl = ("Styles/RBG.png");

            }
            if (rdr["ParkingNo"].ToString() == "35" && rdr["Flag"].ToString() == "1")
            {
                Image47.ImageUrl = ("Styles/RBR.png");
            }

            if (rdr["ParkingNo"].ToString() == "35" && rdr["Flag"].ToString() == "0")
            {
                Image59.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "36" && rdr["Flag"].ToString() == "1")
            {
                Image59.ImageUrl = ("Styles/RBR.png");
            }

            if (rdr["ParkingNo"].ToString() == "36" && rdr["Flag"].ToString() == "0")
            {
                Image71.ImageUrl = ("Styles/RBG.png");
            }
            if (rdr["ParkingNo"].ToString() == "37" && rdr["Flag"].ToString() == "1")
            {
                Image71.ImageUrl = ("Styles/RBR.png");
            }
            else
            {

            }
        }
        con.Close();
    }
    SqlConnection sc = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ToString());
    DateTime end, start;
    string intime;
    private void findupdatelabel()
    {
       
        Callupdate();
        CallOutupdate();
        
    }

    private void Callupdate()
    {
        DateTime date =DateTime.Now;
        var date1 = date.Date;
         String pno;
         intime = DateTime.Now.ToString("HH:mm");
      
        SqlCommand cmd = new SqlCommand("Select * from VehicleParkingInfo where BookingDate=@p2 ", sc);
        sc.Open();
          cmd.Parameters.AddWithValue("@p2",date1.ToString("yyyy-MM-dd"));
         SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        sc.Close();
        if (dt.Rows.Count > 0)
        {
           
            foreach (DataRow row in dt.Rows)
            {
                pno = row["ParkingNo"].ToString();
                end = Convert.ToDateTime(row["InTime"].ToString());
            string end1 = end.ToString("HH:mm");
            end = Convert.ToDateTime(end1);
           
                start = Convert.ToDateTime(intime);
                var result = (int)end.Subtract(start).TotalMinutes;
               
                if (result >= 10 && result<=11)
                {
                   
                    SqlCommand cmd1 = new SqlCommand("update ParkingInfo set Flag=@p1  where ParkingNo=@p2 ", sc);
                    sc.Open();
                    cmd1.Parameters.AddWithValue("@p1", "1");
                    cmd1.Parameters.AddWithValue("@p2", pno);
                    cmd1.ExecuteNonQuery();
                    sc.Close();
                    //ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert(' Found " + result + "');window.location.replace('');</script>");
                }



            }
        }
       
    }

    private void CallOutupdate()
    {
        DateTime date = DateTime.Now;
        var date1 = date.Date;
        String pno;
        intime = DateTime.Now.ToString("HH:mm");

        SqlCommand cmd = new SqlCommand("Select * from VehicleParkingInfo where BookingDate=@p2 ", sc);
        sc.Open();
        cmd.Parameters.AddWithValue("@p2", date1.ToString("yyyy-MM-dd"));
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        sc.Close();
        if (dt.Rows.Count > 0)
        {

            foreach (DataRow row in dt.Rows)
            {
                pno = row["ParkingNo"].ToString();
                end = Convert.ToDateTime(row["OutTime"].ToString());
                string end1 = end.ToString("HH:mm");
                end = Convert.ToDateTime(end1);

                start = Convert.ToDateTime(intime);
                var result = (int)end.Subtract(start).TotalMinutes;

                if (result ==-1)
                {

                    SqlCommand cmd1 = new SqlCommand("update ParkingInfo set Flag=@p1  where ParkingNo=@p2 ", sc);
                    sc.Open();
                    cmd1.Parameters.AddWithValue("@p1", "0");
                    cmd1.Parameters.AddWithValue("@p2", pno);
                    cmd1.ExecuteNonQuery();
                    sc.Close();
                    //ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert(' Found " + result + "');window.location.replace('');</script>");
                }



            }
        }
       


    }
    private void findcount()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 ", con);
        cmd.Parameters.AddWithValue("@p2", "FourWheel");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label26.Text = dt.Rows.Count.ToString();
        con.Close();
        findcount2();
    }

    private void findcount2()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 ", con);
        cmd.Parameters.AddWithValue("@p2", "TwoWheel");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label12.Text = dt.Rows.Count.ToString();
        con.Close();
        findcount3();
    }

    private void findcount3()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 and Flag=@p3 ", con);
        cmd.Parameters.AddWithValue("@p2", "TwoWheel");
        cmd.Parameters.AddWithValue("@p3", "0");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label19.Text = dt.Rows.Count.ToString();
        con.Close();
        findcount4(); 
    }

    private void findcount4()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 and Flag=@p3 ", con);
        cmd.Parameters.AddWithValue("@p2", "TwoWheel");
        cmd.Parameters.AddWithValue("@p3", "1");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label40.Text = dt.Rows.Count.ToString();
        con.Close();
        findcount5(); 
       
    }

    private void findcount5()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 and Flag=@p3 ", con);
        cmd.Parameters.AddWithValue("@p2", "FourWheel");
        cmd.Parameters.AddWithValue("@p3", "1");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label33.Text = dt.Rows.Count.ToString();
        con.Close();
        findcount6();
       
       
    }

    private void findcount6()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["db"].ConnectionString);
        con.Open();
        SqlCommand cmd = new SqlCommand("select * from ParkingInfo where ParkingType=@p2 and Flag=@p3 ", con);
        cmd.Parameters.AddWithValue("@p2", "FourWheel");
        cmd.Parameters.AddWithValue("@p3", "0");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        Label5.Text = dt.Rows.Count.ToString();
        con.Close();
    }
}          