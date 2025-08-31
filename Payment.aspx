<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="User_Confrom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Head" Runat="Server">
    <style type="text/css">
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
            border: 2px solid #999999;
            padding: 1px 4px;
            width: 120px;
        }
        .style8
        {
            border: 2px solid #999999;
            padding: 1px 4px;
            width: 650px;
        }
        .style9
        {
            color: #CC0000;
        }
        .style10
        {
            color: #000000;
            font-size: medium;
        }
        .style11
        {
            font-size: medium;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="height: auto; width:auto; margin-left:150px">
    <table class="style4" >
        <tr>
            <td class="style3" colspan="2" 
                style="font-size: x-large; color: #808080; text-align: left">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span 
                    class="style9">&nbsp; 
              PaymentGatway To Pay Vehicle Digital Parking Charge</span></td>
        </tr>
        <tr class="style10">
            <td class="style7">
               PaymentId:</td>
            <td class="style8">
                <asp:Label ID="lblpaymentId" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
               PaymentDate:</td>
            <td class="style8">
                <asp:Label ID="lblpdate" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
         <tr class="style10">
            <td class="style7">
               PaymentAmount:</td>
            <td class="style8">
                <asp:Label ID="lblpAmount" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                Vehicle Type:</td>
            <td class="style8">
                <asp:Label ID="lblCno" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                Date:</td>
            <td class="style8">
                <asp:Label ID="lblCdate" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                vehicle Number:</td>
            <td class="style8">
                <asp:Label ID="lblVno" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                InTime:</td>
            <td class="style8">
                <asp:Label ID="lblcharge" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                Place:</td>
            <td class="style8">
                <asp:Label ID="lblPlace" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                GeneratedBy:</td>
            <td class="style8">
                <asp:Label ID="lblofficerName" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr class="style10">
            <td class="style7">
                OutTime:</td>
            <td class="style8">
                <asp:Label ID="lblChargeFor" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                <asp:Button ID="Button1" runat="server" ForeColor="#FF3300" 
                    onclick="Button1_Click" Text="PayNow" CssClass="style11" />
            </td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style3" colspan="2">
                
                &nbsp;</td>
        </tr>
    </table>
</div>
</asp:Content>

