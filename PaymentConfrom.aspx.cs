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
        pid.Text = Session["pid"].ToString();
        PDate.Text = DateTime.Now.ToString();
     amount.Text = Session["Amount"].ToString();
      
    }
}