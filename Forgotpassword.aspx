<%@ Page Title="" Language="C#" MasterPageFile="~/Rent.master" AutoEventWireup="true" CodeFile="Forgotpassword.aspx.cs" Inherits="Forgotpassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
        .style2
        {
            color: #FFFFFF;
        }
    .style3
    {
        color: #000000;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div style="height:400px; width:800px; margin-left:250px; margin-top:50px;">


    <table style="width: 100%; height: 260px;">
        <tr>
            <td colspan="3" 
                
                style="text-align: center; font-family: 'Agency FB'; font-size: xx-large; height: 73px; " 
                class="style3">
                Forgot Password</td>
        </tr>
        <tr>
            <td style="font-family: 'Agency FB'; font-size: x-large; width: 186px" 
                class="style3">
                Enter Email Address:</td>
            <td style="width: 284px">
                <asp:TextBox ID="Email1" runat="server" BorderColor="#404037" 
                    BorderStyle="Solid" Height="38px" Width="266px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="Email11" 
                    ErrorMessage="Please enter Email Address" ControlToValidate="Email1" 
                    runat="server" CssClass="style3" />
            </td>
            <td rowspan="4" style="width: 242px">
                <asp:Image ID="Image2" runat="server" Height="180px" 
                    ImageUrl="~/image/clients.png" Width="184px" />
            </td>
        </tr>
        <tr>
            <td style="font-family: 'Agency FB'; font-size: x-large; width: 186px" 
                class="style3">
                Enter New PassWord :</td>
            <td style="width: 284px">
                <asp:TextBox ID="password" runat="server" BorderColor="#404037" 
                    BorderStyle="Solid" Height="37px" Width="266px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPWD" runat="server" 
                    ControlToValidate="password" ErrorMessage="Please enter Password" 
                    CssClass="style3"/>
            </td>
        </tr>
        <tr>
            <td style="font-family: 'Agency FB'; font-size: x-large; color: #404037; width: 186px; height: 17px">
                </td>
            <td style="width: 284px; height: 17px">
            </td>
            <td style="height: 17px">
                </td>
        </tr>
        <tr>
            <td style="font-family: 'Agency FB'; font-size: x-large; width: 186px" 
                class="style2">
                &nbsp;</td>
            <td style="width: 284px">
                <span class="style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </span>
                <asp:Button ID="Button1" runat="server" BorderColor="#6A4141" 
                    BorderStyle="Solid" Font-Size="X-Large" ForeColor="#404037" Height="40px" 
                    Text="Update Password" Width="216px" CssClass="style2" />
            </td>
            <td>
                &nbsp;</td>
        </tr>
    </table>


</div>
</asp:Content>

