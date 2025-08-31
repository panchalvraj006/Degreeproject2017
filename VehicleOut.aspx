<%@ Page Title="" Language="C#" MasterPageFile="~/RtoHome.master" AutoEventWireup="true" CodeFile="VehicleOut.aspx.cs" Inherits="Contect_Us" %>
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
            width: 262px;
        }
        .style4
        {
            font-size: x-large;
            color: #FF3300;
        }
        .style9
        {
            font-size: large;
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
                    <span class="style9">(Vehicle Out)</span></td>
            </tr>
            </table>
        <table style="width: 100%;">
            <tr>
                <td class="style3">Search </td>
            </tr>
            <tr>
                <td class="auto-style10">Select :Vehicle No</td>
                <td class="auto-style11">
                    <asp:DropDownList ID="areaid" runat="server" 
                        DataSourceID="SqlDataSource1" DataTextField="VehicleNo" 
                        DataValueField="VehicleNo">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [VehicleNo] FROM [VehicleParkingInfo] WHERE ([Status] = @Status)">
                        <SelectParameters>
                            <asp:Parameter DefaultValue="IN" Name="Status" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style10">Select :In Time :</td>
                <td class="auto-style11">
                    <asp:DropDownList ID="area" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource2" DataTextField="InTime" 
                        DataValueField="InTime">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT DISTINCT [InTime] FROM [VehicleParkingInfo] WHERE ([VehicleNo] = @VehicleNo)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="VehicleNo" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style10">Select :Area Id:</td>
                <td class="auto-style11">
                    <asp:DropDownList ID="location" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource3" DataTextField="AreaId" 
                        DataValueField="AreaId">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT [AreaId] FROM [VehicleParkingInfo] WHERE ([VehicleNo] = @VehicleNo)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="VehicleNo" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style10">Select :Parking Type</td>
                <td class="auto-style11">
                    <asp:DropDownList ID="parkingtype" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource4" DataTextField="ParkingType" 
                        DataValueField="ParkingType">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT [ParkingType] FROM [VehicleParkingInfo] WHERE ([VehicleNo] = @VehicleNo)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="VehicleNo" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style10">Select&nbsp; Parking No:</td>
                <td class="auto-style11">
                    <asp:DropDownList ID="parkingNo" runat="server" AutoPostBack="True" 
                        DataSourceID="SqlDataSource5" DataTextField="ParkingNo" 
                        DataValueField="ParkingNo">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource5" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:db %>" 
                        SelectCommand="SELECT [ParkingNo] FROM [VehicleParkingInfo] WHERE ([VehicleNo] = @VehicleNo)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="areaid" Name="VehicleNo" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style14"></td>
                <td class="auto-style15"></td>
            </tr>
          
        </table>

        <table style="width: 100%;">

            <tr>
                <td class="style1" colspan="2">
                    <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>

            <tr>
                <td class="style2">
                    <asp:Button ID="Button2" runat="server" BackColor="#CCCCCC" BorderStyle="None" 
                        Font-Size="12pt" Height="55px" onclick="Button2_Click" Text="Vehicle Out" 
                        Width="299px" />
                </td>
                <td>&nbsp;</td>
            </tr>

        </table>
    </div>
</asp:Content>

