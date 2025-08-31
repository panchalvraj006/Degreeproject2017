<%@ Page Title="UserEnquiryForm" Language="C#" MasterPageFile="~/Admin.master" AutoEventWireup="true" CodeFile="ConformTransportquery.aspx.cs" Inherits="Sendquery" %>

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
                    style="height: 35px; width: 37px" /><span class="style17">Confirm User Transport 
                Service Form </span></td>
        </tr>
        <tr>
            <td colspan="3" style="text-align: left" class="style16">
                Confirm<span class="style134" 
                    
                    
                    style="font-style: normal; font-variant: normal; letter-spacing: normal; line-height: normal; orphans: auto; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 1; word-spacing: 0px; -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255);">
                Field Details</span></td>
            <td rowspan="20" class="style139">
                <img alt="" src="easy_taxi-homepage.jpg" 
                    style="height: 534px; width: 404px" class="style139" /></td>
        </tr>
        <tr>
            <td class="style140">
                Confirm
                Request ID:</td>
            <td class="style136">
                <asp:DropDownList ID="rid" runat="server" CssClass="text" 
                    Height="49px" Width="178px" AutoPostBack="True" 
                    DataSourceID="SqlDataSource1" DataTextField="RequestId" 
                    DataValueField="RequestId">
                    <asp:ListItem>Mini Cab Texi</asp:ListItem>
                    <asp:ListItem>AutoRickshaw</asp:ListItem>
                    <asp:ListItem>Sedan High Class Texi</asp:ListItem>
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:db %>" 
                    
                    SelectCommand="SELECT [RequestId] FROM [Transportinfo] WHERE ([Status] = @Status)">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Pending" Name="Status" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
            <td class="style135">
                <asp:Button ID="Button2" runat="server" BackColor="#3399FF" Height="29px" 
                    onclick="Button2_Click" Text="Find" Width="78px" />
            </td>
        </tr>
        <tr>
            <td class="style140">
                &nbsp;Service Provider Name:</td>
            <td class="style136">
                <asp:TextBox ID="spn" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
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
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Mobile No:</td>
            <td class="style136">
                <asp:TextBox ID="mno" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Address:</td>
            <td class="style136">
                <asp:TextBox ID="address" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                City:</td>
            <td class="style136">
                <asp:TextBox ID="city" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Pincode</td>
            <td class="style136">
                <asp:TextBox ID="pincode" runat="server" CssClass="text" Height="28px" 
                    Width="178px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                State:</td>
            <td class="style136">
                <asp:TextBox ID="state" runat="server" Width="172px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style140">
                Country:</td>
            <td class="style136">
                <asp:TextBox ID="contry" runat="server" Width="170px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Select Service&nbsp; For:</td>
            <td class="style136">
                <asp:TextBox ID="selectservicefor" runat="server" Width="170px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Source Location:</td>
            <td class="style136">
                <asp:TextBox ID="slocation" runat="server" Width="165px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Destination Location:</td>
            <td class="style136">
                <asp:TextBox ID="dlocation" runat="server" Width="165px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Date:</td>
            <td class="style136">
                <asp:TextBox ID="date" runat="server" Width="158px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                PayMentMode:</td>
            <td class="style136">
                <asp:TextBox ID="pmode" runat="server" Width="160px"></asp:TextBox>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Select Driver :</td>
            <td class="style136">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" 
                    Height="29px" Width="168px" DataSourceID="SqlDataSource2" 
                    DataTextField="EmpName" DataValueField="EmpName">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:db %>" 
                    SelectCommand="SELECT [EmpName] FROM [Empinfo] WHERE ([EmpType] = @EmpType)">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Transport" Name="EmpType" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
            <td class="style135">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style137">
                Select Car No:</td>
            <td class="style136">
                <asp:DropDownList ID="DropDownList2" runat="server" Height="23px" Width="166px" 
                    AutoPostBack="True">
                    <asp:ListItem>GJ-6 AB 6989</asp:ListItem>
                    <asp:ListItem>GJ-6 AB 6988</asp:ListItem>
                    <asp:ListItem>GJ-6 AB 6978</asp:ListItem>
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
                    Text="Confirm  Request" BorderColor="#0033CC" BorderStyle="Solid" 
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

