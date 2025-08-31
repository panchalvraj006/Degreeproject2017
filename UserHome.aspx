<%@ Page Title="" Language="C#" MasterPageFile="~/UserHome.master" AutoEventWireup="true" CodeFile="UserHome.aspx.cs" Inherits="Default2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <script type="text/javascript">

    function CheckNumericKeyInfo(char1, mozChar) {
        if (mozChar != null) { // Look for a Mozilla-compatible browser
            if ((mozChar >= 48 && mozChar <= 57) || char1 == 8)
                RetVal = true;
            else {
                RetVal = false;
            }
        }
        else { // Must be an IE-compatible Browser
            if ((char1 >= 48 && char1 <= 57) || char1 == 8) RetVal = true;
            else {
                RetVal = false;
            }
        }
        return RetVal;
    }
    </script>
    <style type="text/css">
        .style1
        {
            font-size: x-large;
            color: #FF3300;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="container">
	      <div class="contact-us">				
				<div class="contact-us_left">
					<div class="contact-us_info">
			    	 	<h3 class="style">Welcome :<asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                        </h3>
			    	 		
      				</div>
      			
  				<div class="clear"></div>		
		  </div>
	 </div>	
 
<!---->
</asp:Content>

