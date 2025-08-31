<%@ Page Title="" Language="C#" MasterPageFile="~/Rent.master" AutoEventWireup="true" CodeFile="BInfo.aspx.cs" Inherits="BInfo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
 .style2
        {
        width: 978px;
        border-style: solid;
        border-color: #6A4141;
    }
    .style3
    {
        border-style: solid;
        border-color: #6A4141;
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
                             <li><a href="add.aspx"> Add Vehicle</a></li>
                          <li><a href="Info.aspx">BookedServicesInfo</a></li>
                            <li><a href="BCancel.aspx">cancle Services</a></li>
                            <li><a href="Home.aspx">Logout</a></li>
                        </ul>
                    </td>
                </tr>
                </table>
                </div>
                </div>
                <div style=" height:300px ; width :1000px ; margin-left:150px">

                    <table style="width: 100%; height: 298px;">
                        <tbody class="style3">
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style2">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                                    DataSourceID="SqlDataSource1" Height="219px" Width="982px">
                                    <Columns>
                                        <asp:BoundField DataField="BookingNo" HeaderText="BookingNo" 
                                            SortExpression="BookingNo" />
                                        <asp:BoundField DataField="BookingDate" HeaderText="BookingDate" 
                                            SortExpression="BookingDate" />
                                        <asp:BoundField DataField="BookedBy" HeaderText="BookedBy" 
                                            SortExpression="BookedBy" />
                                        <asp:BoundField DataField="BookedFor" HeaderText="BookedFor" 
                                            SortExpression="BookedFor" />
                                        <asp:BoundField DataField="TotalDays" HeaderText="TotalDays" 
                                            SortExpression="TotalDays" />
                                        <asp:BoundField DataField="Address" HeaderText="Address" 
                                            SortExpression="Address" />
                                        <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                                        <asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />
                                        <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" 
                                            SortExpression="MobileNo" />
                                        <asp:BoundField DataField="CarName" HeaderText="CarName" 
                                            SortExpression="CarName" />
                                        <asp:BoundField DataField="TotalAmount" HeaderText="TotalAmount" 
                                            SortExpression="TotalAmount" />
                                        <asp:BoundField DataField="Description" HeaderText="Description" 
                                            SortExpression="Description" />
                                    </Columns>
                                </asp:GridView>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:db %>" 
                                    SelectCommand="SELECT * FROM [Booking_Info]"></asp:SqlDataSource>
                            </td>
                        </tr>
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                    </table>

                </div>
</asp:Content>

