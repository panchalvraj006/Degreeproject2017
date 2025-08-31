<%@ Page Title="UserEnquiryForm" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="Transportquery.aspx.cs" Inherits="Sendquery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="jquery-2.1.3.min.js" type="text/javascript"></script>
    <link href="jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="jquery-ui.js" type="text/javascript"></script>
    <style type="text/css">
        .style14
        {
            border-style: double;
            border-width: 3px;
            padding: 1px 4px;
            font-size: x-large;
            color: #368099;
        }
        .style16
        {
            border: 1px solid #2582A1;
            padding: 1px 4px;
            font-family: "Arial Narrow";
            font-size: medium;
            font-weight: normal;
        }
        .style17
        {
            font-size: xx-large;
            font-family: "Arial Narrow";
        }
        .style134
        {
            color: #2582A1;
            height: 23px;
            font-family: "Arial Narrow";
            font-size: large;
            border: 1px solid #48928A;
            padding: 1px;
        }
        .text
        {}
        .style135
        {
            font-size: x-large;
            font-weight: normal;
            line-height: 19px;
            width: 241px;
            text-align: left;
            border: 1px solid #2582A1;
            padding: 1px 4px;
        }
        .style136
        {
            width: 5px;
            color: #2582A1;
            font-family: "Arial Narrow";
            border: 1px solid #2582A1;
            padding: 1px 4px;
        }
        .style137
        {
            width: 194px;
            text-align: left;
            border: 1px solid #2582A1;
            padding: 1px 4px;
        }
        .style139
        {
            border: 1px solid #2582A1;
            padding: 1px 4px;
        }
        .style140
        {
            color: #000000;
            width: 194px;
            text-align: left;
            font-family: "Arial Narrow";
            font-size: medium;
            border: 1px solid #2582A1;
            padding: 1px 4px;
        }
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div   style="height:auto; width:1000px; margin-left:150px; background-image:url(image/pbg.png);
         background-repeat: inherit">
        

    <table style="width: 100%; height: 445px;">
        <tr>
            <td colspan="4" class="style14">
                <img alt="" src="image/online_enquiry.png" 
                    style="height: 35px; width: 37px" /><span class="style17">User Transport 
                Service Form </span></td>
        </tr>
        <tr>
            <td colspan="3" style="text-align: left" class="style16">
                <span class="style134" 
                    
                    
                    style="font-style: normal; font-variant: normal; letter-spacing: normal; line-height: normal; orphans: auto; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 1; word-spacing: 0px; -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255);">
                Mandatory Field Details</span></td>
            <td rowspan="18" class="style139">
                <img alt="" src="easy_taxi-homepage.jpg" 
                    style="height: 534px; width: 404px" class="style139" /></td>
        </tr>
        <tr>
            <td class="style140">
                Request ID:</td>
            <td class="style136">
                <asp:Label ID="Eid" runat="server" ForeColor="Black"></asp:Label>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Select Service Provider Name:</td>
            <td class="style136">
                <asp:DropDownList ID="serviceprovider" runat="server" CssClass="text" 
                    Height="49px" Width="178px" AutoPostBack="True" 
                    onselectedindexchanged="serviceprovider_SelectedIndexChanged">
                    <asp:ListItem Value="*8 RS PER KM">Mini Cab Texi</asp:ListItem>
                    <asp:ListItem Value="*5 RS PER KM">AutoRickshaw</asp:ListItem>
                    <asp:ListItem Value="*12 RS PER KM">Sedan High Class Texi</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                <asp:Label ID="charge" runat="server" Font-Size="Small"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style140">
                Email Address:</td>
            <td class="style136">
                <asp:TextBox ID="email" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td  colspan="2" class="style139" style="text-align: left">
                <span class="style134" 
                    
                    
                    style="font-style: normal; font-variant: normal; letter-spacing: normal; line-height: normal; orphans: auto; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 1; word-spacing: 0px; -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255);">
                Personal Details</span></td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                FullName:</td>
            <td class="style136">
                <asp:TextBox ID="fullname" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ErrorMessage="Please Enter Full Name" ForeColor="Red" 
                    ControlToValidate="fullname" style="font-size: small"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style140">
                Mobile No:</td>
            <td class="style136">
                <asp:TextBox ID="mno" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                    ErrorMessage="Please Enter Mobile Number" ForeColor="Red" 
                    ControlToValidate="mno" style="font-size: small"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style140">
                Address:</td>
            <td class="style136">
                <asp:TextBox ID="address" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                    ErrorMessage="Please Enter Address" ForeColor="Red" 
                    ControlToValidate="address" style="font-size: small"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style140">
                City:</td>
            <td class="style136">
                <asp:TextBox ID="city" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                    ErrorMessage="Please Enter City" ForeColor="Red" 
                    ControlToValidate="city" style="font-size: small"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style140">
                Pincode</td>
            <td class="style136">
                <asp:TextBox ID="pincode" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
                    ErrorMessage="Please Enter Pincode" ForeColor="Red" 
                    ControlToValidate="pincode" style="font-size: small"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style140">
                State:</td>
            <td class="style136">
                <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="39px" Width="178px">
                    <asp:ListItem>Gujarat</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Country:</td>
            <td class="style136">
                <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="41px" Width="178px">
                    <asp:ListItem>India</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Select Service&nbsp; For:</td>
            <td class="style136">
                <asp:DropDownList ID="servicefor" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="41px" Width="178px">
                    <asp:ListItem>Single Way</asp:ListItem>
                    <asp:ListItem>Return </asp:ListItem>
                    <asp:ListItem>Full Day</asp:ListItem>
                    <asp:ListItem>Per KM</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Source Location:</td>
            <td class="style136">
                <asp:DropDownList ID="source" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="41px" Width="178px">
                      <asp:ListItem>-Select-</asp:ListItem>
                    <asp:ListItem>Vadodara Railway Station</asp:ListItem>
                    <asp:ListItem>Vadodara Airport</asp:ListItem>
                    <asp:ListItem> Iskon Temple Vadodara</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli Alkapuri</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli Waghodia Road</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli KarliBaug</asp:ListItem>
                    <asp:ListItem>O.P.Road</asp:ListItem>
                    <asp:ListItem>Akota</asp:ListItem>
                    <asp:ListItem>ManjalPur</asp:ListItem>
                    <asp:ListItem>AjwaRoad</asp:ListItem>
                    <asp:ListItem>Limda Waghodia</asp:ListItem>
                    <asp:ListItem>Waghodia Road</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Destination Location:</td>
            <td class="style136">
                <asp:DropDownList ID="destination" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="41px" Width="178px">
                    <asp:ListItem>-Select-</asp:ListItem>
                   <asp:ListItem>Vadodara Railway Station</asp:ListItem>
                    <asp:ListItem>Vadodara Airport</asp:ListItem>
                    <asp:ListItem> Iskon Temple Vadodara</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli Alkapuri</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli Waghodia Road</asp:ListItem>
                    <asp:ListItem>Shrinathji haveli KarliBaug</asp:ListItem>
                    <asp:ListItem>O.P.Road</asp:ListItem>
                    <asp:ListItem>Akota</asp:ListItem>
                    <asp:ListItem>ManjalPur</asp:ListItem>
                    <asp:ListItem>AjwaRoad</asp:ListItem>
                    <asp:ListItem>Limda Waghodia</asp:ListItem>
                    <asp:ListItem>Waghodia Road</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Date:</td>
            <td class="style136">
                <asp:TextBox ID="date" runat="server" 
                    Width="179px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                PayMentMode:</td>
            <td class="style136">
                <asp:DropDownList ID="pmode" runat="server" AutoPostBack="True" 
                    CssClass="text" Height="41px" Width="178px">
                    <asp:ListItem>Cash</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                &nbsp;</td>
            <td class="style136">
                <asp:Button ID="Button1" runat="server" CssClass="text" 
                    Text="Submit Your Request" BorderColor="#0033CC" BorderStyle="Solid" 
                    onclick="Button1_Click" />
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
    </table>
    <script type="text/javascript">
        function ShowPopup(message) {
            $(function () {
                $("#dialog").html(message);
                $("#dialog").dialog({
                    title: "Sahajanand Laser Technology",
                    buttons: {
                        Close: function () {
                            $(this).dialog('close');
                        }
                    },
                    modal: true
                });
            });
        };
    </script>
    <div id="dialog" style="display: none">
    </div>
 </div>
</asp:Content>

