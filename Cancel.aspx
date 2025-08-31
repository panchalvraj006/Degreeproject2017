<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="Cancel.aspx.cs" Inherits="Cancel" %>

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
    .style4
    {
        width: 978px;
        border-style: solid;
        border-color: #6A4141;
        height: 20px;
        text-align: center;
    }
    .style5
    {
        width: 978px;
        border-style: solid;
        border-color: #6A4141;
        height: 233px;
    }
    .style6
    {
        width: 270px;
    }
    .style7
    {
        font-size: x-large;
        color: #6A4141;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

                <div style=" height:300px ; width :1000px ; margin-left:150px">

                    <table style="width: 100%; height: 298px;">
                        <tbody class="style3">
                        <tr>
                            <td class="style4">
                                &nbsp;<span class="style7"><strong>&nbsp; Cancle Booking</strong></span>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style5">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <table style="width: 100%; height: 202px;">
                                    <tr>
                                        <td class="style6">
                                            Please Enter Booking Number :</td>
                                        <td>
                                            <asp:TextBox ID="TextBox1" runat="server" Height="30px" Width="148px"></asp:TextBox>
                                        </td>
                                        <td>
                                            &nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td class="style6">
                                            Reason For Cancle Services :</td>
                                        <td>
                                            <asp:TextBox ID="TextBox2" runat="server" Height="31px" Width="145px"></asp:TextBox>
                                        </td>
                                        <td>
                                            &nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td class="style6">
                                            &nbsp;</td>
                                        <td>
                                            <asp:Button ID="Button1" runat="server" onclick="Button1_Click" 
                                                Text="Cancle Booking" Width="149px" />
                                        </td>
                                        <td>
                                            &nbsp;</td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                    </table>

                </div>
</asp:Content>

