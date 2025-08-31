<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="BookParkingUser.aspx.cs" Inherits="Contect_Us" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Head" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            width: 226px;
        }

        .auto-style2 {
            width: 220px;
        }

        .auto-style3 {
            width: 639px;
        }

        .auto-style5 {
        }

        .auto-style6 {
            width: 431px;
        }

        .auto-style7 {
            width: 291px;
        }

        .auto-style8 {
            width: 291px;
            height: 57px;
        }

        .auto-style9 {
            width: 995px;
            height: 57px;
        }

        .auto-style10 {
            height: 57px;
        }

        .auto-style11 {
            width: 639px;
            height: 57px;
        }

        .auto-style12 {
            width: 291px;
            height: 56px;
        }

        .auto-style13 {
            width: 995px;
            height: 56px;
        }

        .auto-style14 {
            width: 226px;
            height: 56px;
        }

        .auto-style15 {
            width: 639px;
            height: 56px;
        }

        .auto-style16 {
            width: 484px;
            height: 59px;
        }

        .auto-style17 {
            height: 59px;
        }

        .b {
            width: 30px;
            height: 30px;
        }
        .auto-style18 {
            width: 1270px;
            height: 57px;
        }
        .auto-style19 {
            width: 1999px;
            height: 57px;
        }
        .auto-style20 {
            width: 645px;
            height: 57px;
        }
        .style2
        {
            width: 329px;
            height: 56px;
        }
        .style4
        {
            font-size: x-large;
            color: #FF3300;
        }
        .style6
        {
            height: 57px;
        }
        .style7
        {
            width: 339px;
            height: 57px;
        }
        .style8
        {
            width: 339px;
            height: 56px;
            color: #000000;
            font-size: large;
        }
        .style9
        {
            font-size: large;
        }
    .style10
    {
        width: 64px;
        height: 57px;
    }
    .style11
    {
        width: 64px;
        height: 56px;
            color: #000000;
            font-size: large;
        }
    .style12
    {
        width: 375px;
        height: 56px;
    }
    .style13
    {
        width: 211px;
        height: 57px;
    }
        .style15
        {
            color: #000000;
            font-size: large;
        }
        .style16
        {
            width: 211px;
            height: 57px;
            color: #000000;
            font-size: large;
        }
        .style17
        {
            border-style: solid;
            border-width: 1px;
            padding: 1px 4px;
            width: 339px;
            height: 57px;
            font-size: large;
        }
        .style18
        {
            border-style: solid;
            border-width: 1px;
            padding: 1px 4px;
            width: 639px;
            height: 57px;
        }
        .style19
        {
            border-style: solid;
            border-width: 1px;
            padding: 1px 4px;
            height: 57px;
        }
        .style20
        {
            border-style: solid;
            border-width: 1px;
            padding: 1px 4px;
            width: 64px;
            height: 57px;
        }
        .style21
        {
            border-style: solid;
            border-width: 1px;
            padding: 1px 4px;
            width: 339px;
            height: 57px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="height:auto; margin-left:150px; font-weight: 700;">
        <table style="width:1000px;">
            <tr>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style4" colspan="3">Generate Digital Parking Ticket For Vehicle
                    <span class="style9">(Connected With RTO API For Verification)</span></td>
            </tr>
            </table>
        <table style="width: 100%;">
            <tr>
                <td>&nbsp;</td>
            </tr>
        </table>
     
        <table>
            <tr>
                <td class="style16">Owner Photo</td>
                <td class="style6"><span class="style15">Vehicle Photo</td>
            </tr>
            <tr>
                <td class="style13">
                    <asp:Image ID="Image1" runat="server" Height="152px" Width="147px" />
                </td>
                <td class="style6">
                    <asp:Image ID="Image2" runat="server" Height="152px" Width="147px" />
                </td>
            </tr>
        </table>
        <table>
            <tr>
                <td class="style7">Vehicle Register Number</td>
                <td class="style10">
                    <asp:Label ID="lblvrn" runat="server"></asp:Label>
                </td>
                <td class="auto-style10" colspan="2">&nbsp;</td>
            </tr>
            </span><span class="style9">
            <tr>
                <td class="style21">Purchase Date</td>
                <td class="style20">
                    <asp:Label ID="lblpd" runat="server"></asp:Label>
                </td>
                <td class="style19">Select :AreaId</span></span></td>
                <td class="style18">
                    <asp:DropDownList ID="areaid" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource1" DataTextField="AreaId" 
                        DataValueField="AreaId" CssClass="style9">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [AreaId] FROM [ParkingInfo]">
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="style17">Owner Name</td>
                <td class="style20">
                    <span class="style9">
                    <asp:Label ID="lblon" runat="server"></asp:Label>
                </td>
                <td class="style19">Select :Area</span></span></td>
                <td class="style18">
                    <asp:DropDownList ID="area" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource2" DataTextField="Area" DataValueField="Area" 
                        CssClass="style9">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [Area] FROM [ParkingInfo] WHERE ([AreaId] = @AreaId)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="AreaId" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="style17">RCBookNo:</td>
                <td class="style20">
                    <span class="style9">
                    <asp:Label ID="lblcity" runat="server"></asp:Label>
                </td>
                <td class="style19">Select :Location</span></span></td>
                <td class="style18">
                    <asp:DropDownList ID="location" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource3" DataTextField="Location" 
                        DataValueField="Location" CssClass="style9">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [Location] FROM [ParkingInfo] WHERE ([AreaId] = @AreaId)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="AreaId" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="style17">Address</td>
                <td class="style20">
                    <span class="style9">
                    <asp:Label ID="lbladdress" runat="server"></asp:Label>
                </td>
                <td class="style19">Select :Parking Type</span></span></td>
                <td class="style18">
                    <asp:DropDownList ID="parkingtype" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource4" DataTextField="ParkingType" 
                        DataValueField="ParkingType" CssClass="style9">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [ParkingType] FROM [ParkingInfo] WHERE ([AreaId] = @AreaId)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="AreaId" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="style17">Pincode</td>
                <td class="style20">
                    <span class="style9">
                    <asp:Label ID="lblpincode" runat="server"></asp:Label>
                </td>
                <td class="style19">Select&nbsp; Parking No:</span></span></td>
                <td class="style18">
                    <asp:DropDownList ID="parkingNo" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource5" DataTextField="ParkingNo" 
                        DataValueField="ParkingNo" CssClass="style9">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource5" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [ParkingNo] FROM [ParkingInfo] WHERE (([AreaId] = @AreaId) AND ([ParkingType] = @ParkingType) AND ([Flag] = @Flag))">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="AreaId" 
                                PropertyName="SelectedValue" Type="String" />
                            <asp:ControlParameter ControlID="parkingtype" Name="ParkingType" 
                                PropertyName="SelectedValue" Type="String" />
                            <asp:Parameter DefaultValue="0" Name="Flag" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="style8">Register Mobile No.</td>
                <td class="style11">
                    <asp:Label ID="lblmn" runat="server"></asp:Label>
                    </span>
                </td>
                <td class="style12">Select Time:</td>
                <td class="auto-style15">
                    <asp:Label ID="Label1" runat="server" Text="Hour :"></asp:Label>
                    <asp:DropDownList ID="DropDownList1" runat="server">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                        <asp:ListItem>6</asp:ListItem>
                        <asp:ListItem>7</asp:ListItem>
                        <asp:ListItem>8</asp:ListItem>
                        <asp:ListItem>9</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                        <asp:ListItem>11</asp:ListItem>
                        <asp:ListItem>12</asp:ListItem>
                        <asp:ListItem>13</asp:ListItem>
                        <asp:ListItem>14</asp:ListItem>
                        <asp:ListItem>15</asp:ListItem>
                        <asp:ListItem>16</asp:ListItem>
                        <asp:ListItem>17</asp:ListItem>
                        <asp:ListItem>18</asp:ListItem>
                        <asp:ListItem>19</asp:ListItem>
                        <asp:ListItem>20</asp:ListItem>
                    </asp:DropDownList>
                    <span class="style9">
                    <asp:Label ID="Label2" runat="server" Text="Minute :"></asp:Label>
                    <asp:DropDownList ID="DropDownList2" runat="server">
                        <asp:ListItem>00</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                        <asp:ListItem>20</asp:ListItem>
                        <asp:ListItem>30</asp:ListItem>
                        <asp:ListItem>40</asp:ListItem>
                        <asp:ListItem>50</asp:ListItem>
                        <asp:ListItem>60</asp:ListItem>
                        <asp:ListItem></asp:ListItem>
                    </asp:DropDownList>

                </td>
            </tr>
          
            <tr>
                <td class="style8">&nbsp;</td>
                <td class="style11">
                    &nbsp;</td>
                <td class="style12">Select Out Time:</td>
                <td class="auto-style15">
                    <span class="style9">
                    <asp:Label ID="Label3" runat="server" Text="Hour :"></asp:Label>
                    <asp:DropDownList ID="DropDownList3" runat="server">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                        <asp:ListItem>6</asp:ListItem>
                        <asp:ListItem>7</asp:ListItem>
                        <asp:ListItem>8</asp:ListItem>
                        <asp:ListItem>9</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                        <asp:ListItem>11</asp:ListItem>
                        <asp:ListItem>12</asp:ListItem>
                        <asp:ListItem>13</asp:ListItem>
                        <asp:ListItem>14</asp:ListItem>
                        <asp:ListItem>15</asp:ListItem>
                        <asp:ListItem>16</asp:ListItem>
                        <asp:ListItem>17</asp:ListItem>
                        <asp:ListItem>18</asp:ListItem>
                        <asp:ListItem>19</asp:ListItem>
                        <asp:ListItem>20</asp:ListItem>
                    </asp:DropDownList>
                    <asp:Label ID="Label4" runat="server" Text="Minute :"></asp:Label>
                    <asp:DropDownList ID="DropDownList4" runat="server">
                        <asp:ListItem>00</asp:ListItem>
                        <asp:ListItem>10</asp:ListItem>
                        <asp:ListItem>20</asp:ListItem>
                        <asp:ListItem>30</asp:ListItem>
                        <asp:ListItem>40</asp:ListItem>
                        <asp:ListItem>50</asp:ListItem>
                        <asp:ListItem>60</asp:ListItem>
                        <asp:ListItem></asp:ListItem>
                    </asp:DropDownList>

    </span>

                </td>
            </tr>
          
        </table>

        <table style="width: 100%;">

            <tr>
                <td colspan="2">
                    Booking Time Information About Selected Parking Slot :<asp:Label ID="Label5" 
                        runat="server" ForeColor="#CC0000" Text="Label"></asp:Label>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" 
                        GridLines="None" AutoGenerateColumns="False" DataSourceID="SqlDataSource7">
                        <AlternatingRowStyle BackColor="White" />
                        <Columns>
                            <asp:BoundField DataField="AreaId" HeaderText="AreaId" 
                                SortExpression="AreaId" />
                            <asp:BoundField DataField="ParkingNo" HeaderText="ParkingNo" 
                                SortExpression="ParkingNo" />
                            <asp:BoundField DataField="ParkingType" HeaderText="ParkingType" 
                                SortExpression="ParkingType" />
                            <asp:BoundField DataField="InTime" HeaderText="InTime" 
                                SortExpression="InTime" />
                            <asp:BoundField DataField="OutTime" HeaderText="OutTime" 
                                SortExpression="OutTime" />
                        </Columns>
                        <EditRowStyle BackColor="#2461BF" />
                        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                        <RowStyle BackColor="#EFF3FB" />
                        <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                        <SortedAscendingCellStyle BackColor="#F5F7FB" />
                        <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                        <SortedDescendingCellStyle BackColor="#E9EBEF" />
                        <SortedDescendingHeaderStyle BackColor="#4870BE" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource7" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT [AreaId], [ParkingNo], [ParkingType], [InTime], [OutTime] FROM [VehicleParkingInfo] WHERE (([ParkingNo] = @ParkingNo) AND ([BookingDate] = @BookingDate))">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="parkingNo" Name="ParkingNo" 
                                PropertyName="SelectedValue" Type="String" />
                            <asp:SessionParameter DbType="Date" Name="BookingDate" SessionField="DateNow" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSource6" runat="server"></asp:SqlDataSource>
                </td>
            </tr>

            <tr>
                <td class="style2">
                    <asp:Button ID="Button2" runat="server" BackColor="#CCCCCC" BorderStyle="None" 
                        Font-Size="12pt" Height="55px" onclick="Button2_Click" Text="Book Parking Slot For Your IN-OUT Time" 
                        Width="342px" />
                </td>
                <td>&nbsp;</td>
            </tr>

        </table>
    </div>
    </span>
</asp:Content>

