<%@ Page Title="" Language="C#" MasterPageFile="~/Rent.master" AutoEventWireup="true" CodeFile="Confrombooking.aspx.cs" Inherits="Confrombooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .style2
        {
            height: 44px;
        width: 978px;
        border-style: solid;
        border-color: #6A4141;
    }
    .style33
    {
        border-style: solid;
        border-color: #6A4141;
    }
   
        .style3
        {
         width: 345px;
     }
        .style4
        {
            border-style: outset;
            height: 44px;
            width: 345px;
        }
        .style5
        {
            width: 310px;
        }
        .style6
        {
            border-style: outset;
            height: 44px;
            width: 310px;
        }
        .style7
        {
            width: 425px;
        }
        .style8
        {
            border-style: outset;
            height: 44px;
            width: 425px;
            color: #000000;
            font-size: medium;
        }
        .style9
        {
        width: 425px;
        color: #FFFFFF;
        font-size: medium;
    }
        .style10
        {
            width: 345px;
            color: #000000;
            font-size: medium;
            border-style: outset;
        }
        .style11
        {
         width: 345px;
         border-style: outset;
     }
        .style12
        {
            border-style: outset;
        }
        .style13
        {
            width: 310px;
            border-style: outset;
        }
        .style35
    {
        width: 425px;
        color: #000000;
        font-size: medium;
        border-style: outset;
    }
    
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div id="ContainerWrapper">
        <div id="Container">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center" valign="top" style="padding-bottom: 15px;">
                        <ul id="VerticalNavigation">
                            <li><a href="user.aspx">User Dashboard</a></li>
                            
                            <li><a href="Book.aspx"> Book Service</a></li>
                          <li><a href="Info.aspx">BookedServicesInfo</a></li>
                            <li><a href="Cancel.aspx">cancle Services</a></li>
                            <li><a href="Home.aspx">Logout</a></li>
                        </ul>
                    </td>
                </tr>
                </table>
                </div>
                </div>
                <div style=" height: auto ; width :1000px ; margin-left:150px">

                    <table style="width: 100%; height: 298px;">
                        <tbody class="style33">
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style2">
                                <table style="width: 100%; height: 486px;">
                        <tr>
                            <td class="style35">
                                Order Number :</td>
                            <td class="style13">
                                <asp:Label ID="orderno" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td class="style10">
                                Order Booking Date :</td>
                            <td>
                                <asp:Label ID="bookingdate" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="style8">
                                Select Car :</td>
                            <td class="style6">
                                <asp:Label ID="ss" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td class="style4">
                                &nbsp;</td>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Booked By:</td>
                            <td class="style13">
                                <br class="style12" />
                                <asp:Label ID="sid" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td class="style11">
                                Select&nbsp;service Date:<asp:Label ID="sd" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Name Person :</td>
                            <td class="style13">
                                <asp:Label ID="uname" runat="server"></asp:Label>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Deliver Address :</td>
                            <td class="style13">
                                <asp:TextBox ID="address" runat="server" TextMode="MultiLine" ReadOnly="True"></asp:TextBox>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                City :<asp:Label ID="city" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Contact No:</td>
                            <td class="style13">
                                <asp:Label ID="mno" runat="server"></asp:Label>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                State :<asp:Label ID="state" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Services For :</td>
                            <td class="style13">
                                <asp:Label ID="sfor" runat="server" ForeColor="Black"></asp:Label>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Service Charge:</td>
                            <td class="style13">
                                <asp:Label ID="scharge" runat="server" ForeColor="Black"></asp:Label>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pay Option </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Pay By:</td>
                            <td class="style13">
                                <asp:DropDownList ID="payby" runat="server" AutoPostBack="True">
                                    <asp:ListItem Value="Credit card"> By credit card</asp:ListItem>
                                    <asp:ListItem Value="Debit card">By debit card</asp:ListItem>
                                </asp:DropDownList>
                            &nbsp;</td>
                            <td class="style11">
                                &nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" 
                                    Height="33px" Width="103px">
                                    <asp:ListItem>-select-</asp:ListItem>
                                    <asp:ListItem>Cash On Hand</asp:ListItem>
                                    <asp:ListItem>Online Banking</asp:ListItem>
                                    <asp:ListItem>Cheque</asp:ListItem>
                                    <asp:ListItem></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Card Number :</td>
                            <td class="style13">
                                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Bank Name:</td>
                            <td class="style13">
                                <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True">
                                    <asp:ListItem>Bank Of Baroda</asp:ListItem>
                                    <asp:ListItem>HDFC</asp:ListItem>
                                    <asp:ListItem>SBI</asp:ListItem>
                                    <asp:ListItem></asp:ListItem>
                                </asp:DropDownList>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style9">
                                &nbsp;</td>
                            <td class="style5">
                                <br />
                            </td>
                            <td class="style3">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style9">
                                &nbsp;</td>
                            <td class="style5">
                                <asp:Button ID="Button1" runat="server" BorderStyle="None" ForeColor="Black" 
                                    Text="Confrom Payment" Width="253px" Height="37px" 
                                    onclick="Button1_Click" />
                            </td>
                            <td class="style3">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style7">
                                &nbsp;</td>
                            <td class="style5">
                                &nbsp;</td>
                            <td class="style3">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                    </table>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                </td>
                        </tr>
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                    </table>

                </div>
</asp:Content>

