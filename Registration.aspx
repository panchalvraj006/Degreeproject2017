<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="Contact" %>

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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

<div class="contact-bg2">
	 <div class="container">
	      <div class="contact-us">				
				<div class="contact-us_left">
					<div class="contact-us_info">
			    	 	<h3 class="style"></h3>
			    	 		
      				</div>
      			 <div class="company_address">
				     
				   </div>
				</div>				
				<div class="contact_right">
				  <div class="contact-form" style="  margin-left:80px;">
				  	<h3 class="style">Registration Form</h3>
					  
					    	<div>
						    	<span><label>Enter Car Number</label></span> <asp:RequiredFieldValidator ID="RequiredFieldValidator1"
                                        runat="server" ErrorMessage="Enter Car Number" 
                                    ControlToValidate="carno" ForeColor="Red"></asp:RequiredFieldValidator>
                            <span>    <asp:TextBox ID="carno" class="textbox"   runat="server"></asp:TextBox></span>
						    	
						    </div>
                            	<div>
						    	<span><label>Enter Owner Name</label></span> 
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
                                        runat="server" ErrorMessage="Enter Owner Name" 
                                    ControlToValidate="ownername" ForeColor="Red"></asp:RequiredFieldValidator>
                            <span>    <asp:TextBox ID="ownername" class="textbox" runat="server"></asp:TextBox></span>
						    	
						    </div>
                            <div>
						    	<span><label>Enter Password</label></span> 
                                  <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Enter Valid 8 Digit Alpha Numeric Password"
        ValidationExpression="^(?=.*[a-z]).{8,15}$"
        ControlToValidate="Password" ForeColor="Red"></asp:RegularExpressionValidator></h5>
                            <span>    <asp:TextBox ID="Password" class="textbox" runat="server" 
                                    CssClass="input-group-lg" Height="36px" TextMode="Password" Width="479px"></asp:TextBox></span>
						    	
						    </div>
						    <div>
						    	<span><label>E-MAIL</label></span>  	
                                <h5> <asp:RegularExpressionValidator ID="validateEmail"    
  runat="server" ErrorMessage="Invalid email."
  ControlToValidate="email" 
  ValidationExpression="^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$" ForeColor="Red" /> </h5> 
						    	     <span>    <asp:TextBox ID="email" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
						    <div>
						     	<span><label>MOBILE</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4"
                                        runat="server" ErrorMessage="Enter Mobile Number" 
                                    ControlToValidate="mobile" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    <asp:TextBox ID="mobile" class="textbox" runat="server"   OnKeyPress="return CheckNumericKeyInfo(event.keyCode, event.which)" 
                                    MaxLength="10"></asp:TextBox></span>
						    </div>
						    <div>
						    	<span><label>Address</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5"
                                        runat="server" ErrorMessage="Enter Address" 
                                    ControlToValidate="address" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    <asp:TextBox ID="address" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                            <div>
						    	<span><label>City</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6"
                                        runat="server" ErrorMessage="Enter City" 
                                    ControlToValidate="city" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    <asp:TextBox ID="city" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                            <div>
						    	<span><label>State</label></span> 
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7"
                                        runat="server" ErrorMessage="Enter State" 
                                    ControlToValidate="state" ForeColor="Red"></asp:RequiredFieldValidator>
						    	     <span>    <asp:TextBox ID="state" class="textbox" runat="server"></asp:TextBox></span>
						    </div>
                              <div>
						    	<span><label>Pincode</label></span> 
                                  <asp:RequiredFieldValidator ID="RequiredFieldValidator8"
                                        runat="server" ErrorMessage="Enter Pincode" 
                                    ControlToValidate="Pincode" ForeColor="Red" ></asp:RequiredFieldValidator>
						    	     <span>    <asp:TextBox ID="Pincode" class="textbox" runat="server"   OnKeyPress="return CheckNumericKeyInfo(event.keyCode, event.which)" 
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
<div class="fotter">
	 <div class="container">
		 <h3>We Located In 143 City IN INDIA</h3>
		
		
	 </div>
</div>
<!---->
</asp:Content>

