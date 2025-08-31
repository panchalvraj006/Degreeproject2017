<%@ Page Title="" Language="C#" MasterPageFile="~/bfm.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style3
        {
            color: #000000;
        }
     .style5
     {
         color: #000000;
         font-family: "Times New Roman", Times, serif;
         font-size: medium;
     }
     .style6
     {
         font-family: "Times New Roman", Times, serif;
         font-size: medium;
     }
     .style7
     {
         font-family: "Times New Roman", Times, serif;
     }
     .style8
     {
         font-size: medium;
     }
     .style9
     {
         color: #000000;
         font-size: medium;
     }
        .style10
        {
            border-style: solid;
            border-width: 1px;
        }
        .style11
        {
            border-style: solid;
            border-width: 1px;
            color: #000000;
            font-family: "Times New Roman", Times, serif;
            font-size: medium;
        }
        .style12
        {
            border-style: solid;
            border-width: 1px;
            color: #FF3300;
            font-family: "Times New Roman", Times, serif;
            font-size: xx-large;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="height:400px; width:800px; margin-left:250px; margin-top:50px;">


    <table style="width: 100%; height: 260px; font-family: ADMUI3Lg;">
        <tr>
            <td colspan="3" 
                
                style="text-align: center; height: 73px; " 
                class="style12">
                Customer Login</td>
        </tr>
        <tr>
            <td style="width: 186px" 
                class="style11">
                Enter MobileNo:</td>
            <td style="width: 284px" class="style10">
                <asp:TextBox ID="Email1" runat="server" BorderColor="#404037" 
                    BorderStyle="Solid" Height="38px" Width="266px" CssClass="style6"></asp:TextBox>
                    <span class="style7">
                    <br />
                    <asp:RequiredFieldValidator ID="Email11" 
                    ErrorMessage="Please MobileNo" ControlToValidate="Email1" 
                    runat="server" CssClass="style9" ForeColor="Red" />
            </td>
            <td rowspan="2" style="width: 242px" class="style10">
                <asp:Image ID="Image1" runat="server" Height="197px" ImageUrl="~/login.png" 
                    Width="233px" CssClass="style8" />
                </span>
            </td>
        </tr>
        <tr>
            <td style="width: 186px" 
                class="style11">
                Enter PassWord :</td>
            <td style="width: 284px" class="style10">
                <asp:TextBox ID="password" runat="server" BorderColor="#404037" 
                    BorderStyle="Solid" Height="37px" Width="266px" CssClass="style6" 
                    TextMode="Password"></asp:TextBox>
                    <br />
                    <asp:RequiredFieldValidator ID="rfvPWD" runat="server" 
                    ControlToValidate="password" ErrorMessage="Please enter Password" 
                    CssClass="style5" ForeColor="Red"/>
            </td>
        </tr>
        <tr>
            <td style="font-family: 'Agency FB'; font-size: x-large; color: #404037; width: 186px; height: 17px" 
                class="style10">
                </td>
            <td style="width: 284px; height: 17px">
            </td>
            <td rowspan="2" style="width: 242px" class="style6">
                &nbsp;</td>
        </tr>
        <tr>
            <td style="color: #404037; width: 186px" class="style6">
                <asp:HyperLink ID="HyperLink1" runat="server" ForeColor="Black" 
                    NavigateUrl="~/forgotpassword.aspx" CssClass="style3">Forgot Password</asp:HyperLink>
            </td>
            <td style="width: 284px">
                <span class="style5">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="Button1" runat="server" BorderColor="#6A4141" 
                    BorderStyle="Solid" Font-Size="XX-Large" ForeColor="#404037" Height="40px" 
                    Text="Login" Width="216px" CssClass="style6" onclick="Button1_Click" />
            </td>
        </tr>
    </table>


</div>
</asp:Content>

