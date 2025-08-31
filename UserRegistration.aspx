<%@ Page Title="" Language="C#" MasterPageFile="~/bfm.master" AutoEventWireup="true" CodeFile="UserRegistration.aspx.cs" Inherits="Default2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Head" Runat="Server">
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
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div style="height: auto; width:1000px; margin-left:150PX; ">
    <div class="container">
	      <div class="contact-us">				
				<div class="contact-us_left">
					<div class="contact-us_info">
			    	 	<h3 class="style"></h3>
			    	 		
      				</div>
      			 <div class="company_address">
				     
				     <asp:Image ID="Image1" runat="server" Height="186px" 
                         ImageUrl="~/Styles/THEDIGITALPARKING.COM.jpg" Width="326px" />
				     
				   </div>
				</div>				
				<div class="contact_right">
				  <div class="contact-form" style="  margin-left:80px;">
				  	<h3 class="style1">Quick Registration Form</h3>
					  
					    	<div>
						    	<span><label>Enter Vehicle Number</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1"
                                        runat="server" ErrorMessage="Enter Vehicle Number" 
                                    ControlToValidate="txtvno" ForeColor="Red"></asp:RequiredFieldValidator>
                            <span>    
                                <br />
                                <asp:TextBox ID="txtvno" class="textbox"   runat="server"></asp:TextBox>
                               <asp:Button ID="Button2" runat="server" Text="VerifyNumber" 
                                   CausesValidation="False" onclick="Button2_Click" />	
						        <asp:Label ID="Label1" runat="server" ForeColor="#990000"></asp:Label>
						        </span>
						    	
						    </div>
                            	<div>
						    	<span><label>Enter Owner Name</label></span> 
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
                                        runat="server" ErrorMessage="Enter Owner Name" 
                                    ControlToValidate="ownername" ForeColor="Red"></asp:RequiredFieldValidator>
                            <span>    
                                    <br />
                                    <asp:TextBox ID="ownername" class="textbox" runat="server" ReadOnly="True"></asp:TextBox></span>
						    	
						    </div>
                            <div>
						    	<span><label>Enter Password</label></span> 
                                  <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Enter Valid 8 Digit Alpha Numeric Password"
        ValidationExpression="^(?=.*[a-z]).{8,15}$"
        ControlToValidate="Password" ForeColor="Red"></asp:RegularExpressionValidator>
                            <span>    
                                <br />
                                <asp:TextBox ID="Password" class="textbox" runat="server" TextMode="Password"></asp:TextBox></span>
						    	
						     
						    	
						    </div>
						    <div>
						    	<span><label>E-MAIL</label></span> <asp:RegularExpressionValidator ID="validateEmail"    
  runat="server" ErrorMessage="Invalid email."
  ControlToValidate="email" 
  ValidationExpression="^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$" ForeColor="Red" />
						    	     <span>    
                                <br />
                                <asp:TextBox ID="email" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
						    <div>
						     	<span><label>MOBILE</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4"
                                        runat="server" ErrorMessage="Enter Mobile Number" 
                                    ControlToValidate="mobile" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    
                                <br />
                                <asp:TextBox ID="mobile" class="textbox" runat="server"   OnKeyPress="return CheckNumericKeyInfo(event.keyCode, event.which)" 
                                    MaxLength="10"></asp:TextBox></span>
						    </div>
						    <div>
						    	<span><label>Address</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5"
                                        runat="server" ErrorMessage="Enter Address" 
                                    ControlToValidate="address" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    
                                <br />
                                <asp:TextBox ID="address" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                            <div>
						    	<span><label>City</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6"
                                        runat="server" ErrorMessage="Enter City" 
                                    ControlToValidate="city" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    
                                <br />
                                <asp:TextBox ID="city" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                            <div>
						    	<span><label>State</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7"
                                        runat="server" ErrorMessage="Enter State" 
                                    ControlToValidate="state" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    
                                <br />
                                <asp:TextBox ID="state" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                              <div>
						    	<span><label>Pincode</label></span> 
                                  <asp:RequiredFieldValidator ID="RequiredFieldValidator8"
                                        runat="server" ErrorMessage="Enter Pincode" 
                                    ControlToValidate="Pincode" ForeColor="Red" ></asp:RequiredFieldValidator>
						    	     <span>    
                                  <br />
                                  <asp:TextBox ID="Pincode" class="textbox" runat="server"   OnKeyPress="return CheckNumericKeyInfo(event.keyCode, event.which)" 
                                    MaxLength="6"></asp:TextBox></span>
						    </div>
						   <div>
                               <asp:Button ID="Button1" runat="server" Text="Register" 
                                   onclick="Button1_Click" />	
						  </div>
					   
				    </div>
  				</div>		
  				<div class="clear"></div>		
		  </div>
	 </div>	
</div>	 


<!---->
</asp:Content>

