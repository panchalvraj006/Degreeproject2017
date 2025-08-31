using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_Confrom : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
     Label1.Text=      Session["name"].ToString();
      Label2.Text=         Session["vno"].ToString();
    
        Label4.Text = Session["cno"].ToString();
        Label6.Text = Session["name"].ToString();
        Label5.Text = Session["cno"].ToString();
    
        Label8.Text = DateTime.Now.ToString();
      
    }
}