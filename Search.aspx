<%@ Page Title="" Language="C#" MasterPageFile="~/AdminHome.master" AutoEventWireup="true" CodeFile="Search.aspx.cs" Inherits="Contect_Us" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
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
        .style1
        {
            font-size: x-large;
        }
        .style2
        {
            width: 329px;
            height: 56px;
        }
        .style3
        {
            width: 287px;
        color: #000000;
        font-size: large;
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
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="height:auto; font-weight: 700;">
        <table style="width: 100%;">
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
                <td class="style3">Search Vehicle By Register Number :</td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    <asp:Button ID="Button1" runat="server" 
                        Text="Connect With Rto For Verification" OnClick="Button1_Click" />
                    <asp:Label ID="lblnd" runat="server"></asp:Label>
                </td>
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
                <td class="style12"></td>
                <td class="auto-style15"></td>
            </tr>
          
        </table>

        <table style="width: 100%;">

            <tr>
                <td class="style1" colspan="2">
                    &nbsp;</td>
            </tr>

            <tr>
                <td class="style2">
                    <asp:Button ID="Button2" runat="server" BackColor="#CCCCCC" BorderStyle="None" 
                        Font-Size="12pt" Height="55px" onclick="Button2_Click" Text="Allow Parking" 
                        Width="299px" />
                </td>
                <td>&nbsp;</td>
            </tr>

        </table>
    </div>
</asp:Content>

