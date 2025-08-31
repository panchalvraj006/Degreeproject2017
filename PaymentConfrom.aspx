<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="PaymentConfrom.aspx.cs" Inherits="User_Confrom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Head" Runat="Server">
    <style type="text/css">
        .style1
        {
            color: #FF0000;
        }
        .style3
        {
            border: 2px solid #999999;
            padding: 1px 4px;
        }
    .style4
    {
        width: 800px;
        height: 290px;
    }
    .style7
    {
        width: 81px;
        border: 2px solid #999999;
        padding: 1px 4px;
    }
    .style8
    {
        border: 2px solid #999999;
        padding: 1px 4px;
        width: 689px;
    }
    .style9
    {
        color: #CC0000;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="height:300px; width:auto; margin-left:150px">
    <table class="style4">
        <tr>
            <td class="style3" colspan="2" 
                style="font-size: x-large; color: #808080; text-align: left">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span 
                    class="style9"> Payment Confirmation Receipt</span></td>
        </tr>
        <tr>
            <td class="style7">
                PaymentId:</td>
            <td class="style8">
                <asp:Label ID="pid" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style7">
                PaymentDate:</td>
            <td class="style8">
                <asp:Label ID="PDate" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style7">
                Paid Amount :</td>
            <td class="style8">
                <asp:Label ID="amount" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                <span class="style1">** Copy Of Payment Send to Digital Parking system And Confrom Address Of&nbsp; Owner </span>
            </td>
        </tr>
    </table>
</div>
</asp:Content>

