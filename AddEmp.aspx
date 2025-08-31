<%@ Page Title="User Registration Form" Language="C#" MasterPageFile="~/Sp.master" AutoEventWireup="true" CodeFile="AddEmp.aspx.cs" Inherits="PatientRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="jquery-2.1.3.min.js" type="text/javascript"></script>
    <link href="jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="jquery-ui.js" type="text/javascript"></script>
    <style type="text/css">
        .style14
        {
            font-size: x-large;
            color: #368099;
        }
        .text
        {}
        .style19
        {
            color: #000000;
            height: 40px;
        }
        .style20
        {
            color: #000000;
        }
        .style22
        {
            width: 1000px;
            height: 445px;
        }
        .style23
        {
            width: 487px;
        }
        .style24
        {
            width: 534px;
            text-align: left;
            font-family: Lato;
            color: #000000;
        }
        .style25
        {
            width: 400px;
            text-align: left;
        }
        .style26
        {
            width: 14px;
            color: #000000;
        }
        .style27
        {
            width: 400px;
        }
        .style28
        {
            width: 400px;
            color: #000000;
        }
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div   style="height:auto; width:auto; margin-left:150px ; background-color:White  ; background-image:url(Digitalpassport/dpbg.png);
         width:1000px">

    <table class="style22">
        <tr>
            <td colspan="4" class="style14">
                Add New 
                Employee Detail Form</td>
        </tr>
        <tr>
            <td colspan="3" style="text-align: left" class="style20">
                <span class="style19" 
                    
                    style="font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 14px; font-style: normal; font-variant: normal; font-weight: 100; letter-spacing: normal; line-height: normal; orphans: auto; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 1; word-spacing: 0px; -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255);">
                Mandatory Field Details</span></td>
            <td rowspan="17" class="style23">
                <asp:Image ID="Image2" runat="server" Height="504px" 
                    ImageUrl="~/images/addemp.png" Width="300px" />
            </td>
        </tr>
        <tr>
            <td class="style24">
      Employee ID:</td>
            <td class="style25">
                <asp:TextBox ID="eno" runat="server" BorderColor="#304D75" BorderWidth="1px" 
                    Height="25px" Width="150px" 
                    MaxLength="12"></asp:TextBox>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
            <tr>
            <td class="style24">
  Employee FullName:</td>
            <td class="style25">
                <asp:TextBox ID="fname" runat="server" BorderColor="#304D75" BorderWidth="1px" 
                    Height="25px" Width="150px"></asp:TextBox>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
       
        <tr>
            <td class="style24">
                Employee Password:</td>
            <td class="style25">
                <asp:TextBox ID="password" runat="server" BorderColor="#304D75" 
                    BorderWidth="1px" Height="25px" Width="150px"></asp:TextBox>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
       
        <tr>
            <td class="style24">
               Gender:</td>
            <td class="style25">
                <asp:DropDownList ID="gender" runat="server" AutoPostBack="True" 
                    Height="31px" Width="156px">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
       
       <tr>
            <td class="style24">
                Employee Contact No</td>
            <td class="style25">


                <asp:TextBox ID="emno" runat="server" BorderColor="#304D75" BorderWidth="1px" 
                    Height="25px" Width="150px"></asp:TextBox>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
       
       <tr>
            <td class="style24">
           Employee Speciality:</td>
            <td class="style25">


                <asp:DropDownList ID="spel" runat="server" AutoPostBack="True" 
                    Height="31px" Width="400px">
                   
             <asp:ListItem>alignment and brakes technician</asp:ListItem>
        <asp:ListItem>apprentice mechanic, automotive radiators</asp:ListItem>
        <asp:ListItem>apprentice mechanic, trucks and transport vehicles</asp:ListItem>
        <asp:ListItem>apprentice motor vehicle mechanic</asp:ListItem>
        <asp:ListItem>apprentice repairer, truck trailers</asp:ListItem>
        <asp:ListItem>apprentice repairman, truck trailers</asp:ListItem>
        <asp:ListItem>apprentice repairwoman, truck trailers</asp:ListItem>
        <asp:ListItem>automatic transmission mechanic - motor vehicle</asp:ListItem>
        <asp:ListItem>automatic transmission technician - motor vehicles</asp:ListItem>
        <asp:ListItem>automobile mechanic</asp:ListItem>
        <asp:ListItem>automobile service mechanic</asp:ListItem>
        <asp:ListItem>automotive air conditioning mechanic</asp:ListItem>
        <asp:ListItem>automotive brake mechanic</asp:ListItem>
        <asp:ListItem>automotive brake repairer</asp:ListItem>
        <asp:ListItem>automotive brake repairman</asp:ListItem>
        <asp:ListItem>automotive brake repairwoman</asp:ListItem>
        <asp:ListItem>automotive brake specialist</asp:ListItem>
        <asp:ListItem>automotive carburetor mechanic</asp:ListItem>
        <asp:ListItem>automotive drive trains technician</asp:ListItem>
        <asp:ListItem>automotive electrical and tune-up service technician</asp:ListItem>
        <asp:ListItem>automotive electrical mechanic</asp:ListItem>
        <asp:ListItem>automotive electrical technician</asp:ListItem>
        <asp:ListItem>automotive engine mechanic inspector</asp:ListItem>
        <asp:ListItem>automotive mechanic</asp:ListItem>
        <asp:ListItem>automotive mechanical repairer</asp:ListItem>
        <asp:ListItem>automotive mechanical repairman</asp:ListItem>
        <asp:ListItem>automotive mechanical repairwoman</asp:ListItem>
        <asp:ListItem>automotive radiator mechanic</asp:ListItem>
        <asp:ListItem>automotive radiator mechanic apprentice</asp:ListItem>
        <asp:ListItem>automotive radiator repairer</asp:ListItem>
        <asp:ListItem>automotive radiator repairman</asp:ListItem>
        <asp:ListItem>automotive radiator repairwoman</asp:ListItem>
        <asp:ListItem>automotive repairer</asp:ListItem>
        <asp:ListItem>automotive repairman</asp:ListItem>
        <asp:ListItem>automotive repairwoman</asp:ListItem>
        <asp:ListItem>automotive service technician</asp:ListItem>
        <asp:ListItem>automotive service technician apprentice</asp:ListItem>
        <asp:ListItem>automotive service technician - electrical and fuel systems</asp:ListItem>
        <asp:ListItem>automotive service technician - fuel and electronics systems</asp:ListItem>
        <asp:ListItem>automotive service technician - steering, suspension and brakes</asp:ListItem>
        <asp:ListItem>automotive service technician - transmission</asp:ListItem>
        <asp:ListItem>automotive technician - air conditioning system</asp:ListItem>
        <asp:ListItem>automotive technician - automatic transmission systems</asp:ListItem>
        <asp:ListItem>automotive technician - brakes systems</asp:ListItem>
        <asp:ListItem>automotive technician, drive trains</asp:ListItem>
        <asp:ListItem>automotive technician - electrical and electronic systems</asp:ListItem>
        <asp:ListItem>automotive technician - engine and fuel systems</asp:ListItem>
        <asp:ListItem>automotive technician - front-end systems</asp:ListItem>
        <asp:ListItem>automotive technician - fuel systems</asp:ListItem>
        <asp:ListItem>automotive technician - standard transmission systems</asp:ListItem>
        <asp:ListItem>automotive technician - transmission systems</asp:ListItem>
        <asp:ListItem>automotive vehicle tester</asp:ListItem>
        <asp:ListItem>automotive vehicle testing mechanic</asp:ListItem>
        <asp:ListItem>brake systems mechanic</asp:ListItem>
        <asp:ListItem>bus and transport mechanic</asp:ListItem>
        <asp:ListItem>bus and truck mechanic</asp:ListItem>
        <asp:ListItem>bus mechanic</asp:ListItem>
        <asp:ListItem>car mechanic</asp:ListItem>
        <asp:ListItem>commercial trailer mechanic</asp:ListItem>
        <asp:ListItem>commercial trailer technician</asp:ListItem>
        <asp:ListItem>commercial transport vehicle mechanic</asp:ListItem>
        <asp:ListItem>diagnostic technician - motor vehicles</asp:ListItem>
        <asp:ListItem>engine mechanic - motor vehicle</asp:ListItem>
        <asp:ListItem>front-end mechanic</asp:ListItem>
        <asp:ListItem>fuel and electrical systems technician - motor vehicle</asp:ListItem>
        <asp:ListItem>garage mechanic</asp:ListItem>
        <asp:ListItem>mechanical repairer, motor vehicle</asp:ListItem>
        <asp:ListItem>mechanical repairman, motor vehicle</asp:ListItem>
        <asp:ListItem>mechanical repairwoman, motor vehicle</asp:ListItem>
        <asp:ListItem>mechanical upgrader - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>mechanic, automobile</asp:ListItem>
        <asp:ListItem>mechanic, bus</asp:ListItem>
        <asp:ListItem>mechanic, car</asp:ListItem>
        <asp:ListItem>mechanic, motor vehicle</asp:ListItem>
        <asp:ListItem>mechanic - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>mechanic, truck</asp:ListItem>
        <asp:ListItem>motor mechanic - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>motor repairer - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>motor repairman - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>motor repairwoman - motor vehicle manufacturing</asp:ListItem>
        <asp:ListItem>motor vehicle diesel engine mechanic</asp:ListItem>
        <asp:ListItem>motor vehicle fuel conversion technician</asp:ListItem>
        <asp:ListItem>motor vehicle fuel-systems and electric-systems mechanic</asp:ListItem>
        <asp:ListItem>motor vehicle mechanic</asp:ListItem>
        <asp:ListItem>motor vehicle mechanical repairer</asp:ListItem>
        <asp:ListItem>motor vehicle mechanical repairman</asp:ListItem>
        <asp:ListItem>motor vehicle mechanical repairwoman</asp:ListItem>
        <asp:ListItem>motor vehicle technician</asp:ListItem>
        <asp:ListItem>motor vehicle transmission mechanic</asp:ListItem>
        <asp:ListItem>new car mechanic</asp:ListItem>
        <asp:ListItem>repairer, trucks and transport vehicles</asp:ListItem>
        <asp:ListItem>repairman, trucks and transport vehicles</asp:ListItem>
        <asp:ListItem>repairwoman, trucks and transport vehicles</asp:ListItem>
        <asp:ListItem>service technician, after sales service - motor vehicles</asp:ListItem>
        <asp:ListItem>service technician - motor vehicle repair</asp:ListItem>
        <asp:ListItem>testing mechanic, automotive vehicles</asp:ListItem>
        
        <asp:ListItem>tune-up mechanic - motor vehicle</asp:ListItem>
        <asp:ListItem>tune-up specialist - motor vehicle</asp:ListItem>
        <asp:ListItem>wheel alignment and brake mechanic</asp:ListItem>
        <asp:ListItem>wheel alignment and brake specialist</asp:ListItem>

                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
           <tr>
            <td class="style24">
             Employee Experience:</td>
            <td class="style25">
                <asp:DropDownList ID="exp" runat="server" AutoPostBack="True" 
                    Height="31px" Width="156px">
                    <asp:ListItem>1 Year</asp:ListItem>
                    <asp:ListItem>2 Year</asp:ListItem>
                    <asp:ListItem>3 Year</asp:ListItem>
                    <asp:ListItem>4 Year</asp:ListItem>
                    <asp:ListItem>5 Year</asp:ListItem>
                    <asp:ListItem>6 Year</asp:ListItem>
                    <asp:ListItem>7 Year</asp:ListItem>
                    <asp:ListItem>8 Year</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
           Employee Verification:</td>
            <td class="style25">
                <asp:DropDownList ID="verify" runat="server" AutoPostBack="True" 
                    Height="38px" Width="400px">
                    <asp:ListItem>Authorised Ford Employee And Verify By PickAndCare Services </asp:ListItem>
                    <asp:ListItem>Authorised Honda Employee And Verify By PickAndCare Services </asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
                Employee Work With:</td>
            <td class="style27">
                <asp:DropDownList ID="workwith" runat="server" AutoPostBack="True" 
                    Height="31px" Width="156px">
                    <asp:ListItem>Ford</asp:ListItem>
                    <asp:ListItem>Honda</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
                Employee City:</td>
            <td class="style28">
                <asp:DropDownList ID="city" runat="server" AutoPostBack="True" 
                    Height="31px" Width="156px">
                    <asp:ListItem>Vadodara</asp:ListItem>
                    <asp:ListItem>Surat</asp:ListItem>
                    <asp:ListItem>Ahmedabad</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
                Employee State:</td>
            <td class="style28">
                <asp:DropDownList ID="state" runat="server" AutoPostBack="True" 
                    Height="31px" Width="156px">
                    <asp:ListItem>Gujarat</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
                Employee Image:</td>
            <td class="style28">
                <asp:FileUpload ID="addimage" runat="server" />
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="style24">
                &nbsp;</td>
            <td class="style27">
                <asp:Button ID="Button1" runat="server" CssClass="text" Text="Submit" 
                    BorderColor="#405572" BorderStyle="Solid" Width="155px" 
                    onclick="Button1_Click" />
            </td>
            <td class="style26">
                &nbsp;</td>
        </tr>
    </table>
    <script type="text/javascript">
        function ShowPopup(message) {
            $(function () {
                $("#dialog").html(message);
                $("#dialog").dialog({
                    title: "VIR ATTANDANCE SYSTEM ",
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

