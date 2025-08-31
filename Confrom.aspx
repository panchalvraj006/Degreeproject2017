<%@ Page Title="" Language="C#" MasterPageFile="~/RtoHome.master" AutoEventWireup="true" CodeFile="Confrom.aspx.cs" Inherits="User_Confrom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style type="text/css">
        .style1
        {
            color: #FF0000;
        }
        .style2
        {
            width: 265px;
            border: 2px solid #999999;
            padding: 1px 4px;
        }
        .style3
        {
            border: 2px solid #999999;
            padding: 1px 4px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<div style="height:300px; width:auto">
    <table style="width:800px; height:290px;">
        <tr>
            <td class="style3" colspan="2" 
                style="font-size: x-large; color: #808080; text-align: left">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                Vehicle Entry Acceptes</td>
        </tr>
        <tr>
            <td class="style2">
                Challan Number:</td>
            <td class="style3">
                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style2">
                Date:</td>
            <td class="style3">
                <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style2">
                vehicle Owner Name</td>
            <td class="style3">
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style2">
                vehicle Number:</td>
            <td class="style3">
                <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                <asp:Label ID="Label7" runat="server" style="color: #FF0000" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                <span class="style1">** Digital Copy Of&nbsp; </span>
                <asp:Label ID="Label5" runat="server" CssClass="style1" Text="Label"></asp:Label>
                <span class="style1">&nbsp;Send to RTO system And Confrom Address Of&nbsp; Owner
                </span>
                <asp:Label ID="Label6" runat="server" CssClass="style1" Text="Label"></asp:Label>
            </td>
        </tr>
    </table>
</div>
</asp:Content>

