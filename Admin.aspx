<%@ Page Title="" Language="C#" MasterPageFile="~/Rent.master" AutoEventWireup="true" CodeFile="Admin.aspx.cs" Inherits="Admin" %>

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
                          <li><a href="ConformTransportquery.aspx">ConfirmBookedServicesInfo</a></li>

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
                                <asp:Label ID="Label1" runat="server" Font-Size="35pt" ForeColor="#6A4141" 
                                    Height="82px" Width="599px"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                    </table>

                </div>
</asp:Content>

