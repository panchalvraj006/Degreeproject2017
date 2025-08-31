<%@ Page Title="" Language="C#" MasterPageFile="~/bfm.master" AutoEventWireup="true" CodeFile="Book.aspx.cs" Inherits="Book" %>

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
            width: 215px;
        }
        .style4
        {
            border-style: outset;
            height: 44px;
            width: 215px;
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
            width: 215px;
            color: #000000;
            font-size: medium;
            border-style: outset;
        }
        .style11
        {
            width: 215px;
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
                                Select Vehicle&nbsp; :</td>
                            <td class="style6">
                                <asp:DropDownList ID="sservices" runat="server" AutoPostBack="True" 
                                    Height="48px" Width="237px" DataSourceID="SqlDataSource1" 
                                    DataTextField="CarName" DataValueField="CarName">
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:db %>" 
                                    SelectCommand="SELECT [CarName] FROM [Vehicle_Info]"></asp:SqlDataSource>
                            </td>
                            <td class="style4">
                                PER&nbsp; DAY CHARGE:</td>
                            <td class="style2">
                                <asp:DropDownList ID="price" runat="server" AutoPostBack="True" 
                                    Height="29px" Width="235px" DataSourceID="SqlDataSource2" 
                                    DataTextField="PricePerDay" DataValueField="PricePerDay">
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:db %>" 
                                    SelectCommand="SELECT [PricePerDay] FROM [Vehicle_Info] WHERE ([CarName] = @CarName)">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="sservices" Name="CarName" 
                                            PropertyName="SelectedValue" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Booked by:</td>
                            <td class="style13">
                                <asp:Label ID="cid" runat="server" ForeColor="Black"></asp:Label>
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Name Person :</td>
                            <td class="style13">
                                <asp:TextBox ID="name" runat="server"></asp:TextBox>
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
                                <asp:TextBox ID="address" runat="server" TextMode="MultiLine"></asp:TextBox>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                City :</td>
                            <td class="style13">
                                <asp:DropDownList ID="city" runat="server" AutoPostBack="True" Height="33px" 
                                    Width="100px">
                                    <asp:ListItem>Vadodara</asp:ListItem>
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
                            <td class="style35">
                                State :</td>
                            <td class="style13">
                                <asp:DropDownList ID="state" runat="server" AutoPostBack="True" Height="32px" 
                                    Width="95px">
                                    <asp:ListItem>Gujarat</asp:ListItem>
                                </asp:DropDownList>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Contact No:</td>
                            <td class="style13">
                                <asp:TextBox ID="Contactno" runat="server" CausesValidation="True"></asp:TextBox>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Select&nbsp;service Date:</td>
                            <td class="style13">
                                <asp:TextBox ID="servicedate" runat="server" Height="44px" Width="189px"></asp:TextBox>
                            </td>
                            <td class="style11">
                                <asp:Calendar ID="Calendar1" runat="server" BackColor="#FFFFCC" 
                                    BorderColor="#FFCC66" BorderWidth="1px" DayNameFormat="Shortest" 
                                    Font-Names="Verdana" Font-Size="8pt" ForeColor="#663399" Height="200px" 
                                    ondaybfmer="Calendar1_Daybfmer1" 
                                    onselectionchanged="Calendar1_SelectionChanged" ShowGridLines="True" 
                                    Width="220px">
                                    <DayHeaderStyle BackColor="#FFCC66" Font-Bold="True" Height="1px" />
                                    <NextPrevStyle Font-Size="9pt" ForeColor="#FFFFCC" />
                                    <OtherMonthDayStyle ForeColor="#CC9966" />
                                    <SelectedDayStyle BackColor="#CCCCFF" Font-Bold="True" />
                                    <SelectorStyle BackColor="#FFCC66" />
                                    <TitleStyle BackColor="#990000" Font-Bold="True" Font-Size="9pt" 
                                        ForeColor="#FFFFCC" />
                                    <TodayDayStyle BackColor="#FFCC66" ForeColor="White" />
                                </asp:Calendar>
                            </td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                &nbsp;Services For :</td>
                            <td class="style13">
                                <asp:DropDownList ID="days" runat="server" AutoPostBack="True" Height="26px" 
                                    Width="119px">
                                    <asp:ListItem Value="1">Today (Only)</asp:ListItem>
                                </asp:DropDownList>
                                <br class="style12" />
                            </td>
                            <td class="style11">
                                &nbsp;</td>
                            <td>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style35">
                                Total Amount:</td>
                            <td class="style13">
                                <asp:Label ID="scharge" runat="server" ForeColor="Black"></asp:Label>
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
                                    Text="Confrom service" Width="253px" Height="37px" 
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

