<%@ Page Title="" Language="C#" MasterPageFile="~/DoHome.master" AutoEventWireup="true" CodeFile="Vehicle_Registration_Form.aspx.cs" Inherits="Dealer_Vehicle_Registration_Form" %>

<%--<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>--%>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            width: 107px;
        }

        .auto-style2 {
            width: 137px;
        }

        .auto-style3 {
            width: 220px;
        }

        .auto-style4 {
        }

        .auto-style5 {
            width: 363px;
        }

        .auto-style6 {
            width: 220px;
            height: 26px;
        }

        .auto-style7 {
            height: 26px;
        }

        .auto-style8 {
            width: 150px;
        }

        .auto-style10 {
            width: 1053px;
        }
        .auto-style11 {
            width: 107px;
            height: 59px;
        }
        .auto-style12 {
            height: 59px;
        }
        .auto-style13 {
            height: 26px;
            width: 572px;
        }
        .auto-style14 {
            width: 572px;
        }
        .auto-style15 {
            height: 59px;
            width: 572px;
        }
        .style3
        {
            width: 221px;
            height: 59px;
        }
        .style4
        {
            width: 221px;
            height: 26px;
        }
        .style5
        {
            width: 221px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div>
        <table style="width: 100%;">
            <tr>
                <td class="auto-style5">&nbsp;</td>
               
                <td>&nbsp;</td>
            </tr>
        </table>
      
        <table style="width: 100%;">
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td>
                    <asp:Label ID="lbluser_information" runat="server" 
                        Text="Register Vehicle Owner Information" Font-Bold="True" Font-Size="X-Large" 
                        ForeColor="#FF3300"></asp:Label>
                    <asp:ScriptManager ID="ScriptManager1" runat="server">
                    </asp:ScriptManager>
                    
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div><asp:Label ID="Label1" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label></div>
        <table>
            <tr>
                <td class="style4">Vehicle Type</td>
                <td class="auto-style13">
                    <asp:UpdatePanel ID="up10" runat="server">
                        <ContentTemplate>
                            <asp:DropDownList ID="ddlvt" runat="server" Width="194px" AutoPostBack="True" OnTextChanged="ddlvt_TextChanged">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem Value="New">New</asp:ListItem>
                                <asp:ListItem Value="Second Hand">Second Hand</asp:ListItem>
                            </asp:DropDownList>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td class="auto-style7">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style4">First R.C.Book No.</td>
                <td class="auto-style13">
                    <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                        <ContentTemplate>
                            <asp:TextBox ID="txtrcbook" runat="server" Width="194px" AutoPostBack="True" 
                                OnTextChanged="txtshui_TextChanged"></asp:TextBox>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td class="auto-style7">&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">Purchase Date</td>
                <td class="auto-style14">
                    <asp:UpdatePanel ID="Up1" runat="server">
                        <ContentTemplate>
                            <asp:TextBox ID="txtPdate" runat="server" AutoPostBack="True" 
                                OnTextChanged="txtshui_TextChanged" TextMode="Date" Width="194px"></asp:TextBox>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">Vehicle Registration Number:</td>
                <td class="auto-style14">
                            <asp:TextBox ID="txtVno" runat="server" Width="194px" 
                                AutoPostBack="True" OnTextChanged="txtshui_TextChanged"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">Owner Name</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txton" runat="server" Width="194px" Height="22px"></asp:TextBox>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Please Enter The Name Only" ControlToValidate="txton" SetFocusOnError="True" ValidationExpression="^[a-zA-Z''-'\s]{1,40}$" ForeColor="#CC0000" Display="Dynamic"></asp:RegularExpressionValidator>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txton" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:UpdatePanel ID="Up5" runat="server">
                    </asp:UpdatePanel>
                </td>
            </tr>
            <tr>
                <td class="style5">Date Of Birth</td>
                <td class="auto-style14">
                            <asp:TextBox ID="txtOwnerDob" runat="server" Width="194px" 
                                AutoPostBack="True" OnTextChanged="txtshui_TextChanged" 
                        TextMode="Date"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td class="style3">Registration City</td>
                <td class="auto-style15">
                    <asp:UpdatePanel ID="Up2" runat="server">
                        <ContentTemplate>
                            <asp:DropDownList ID="ddlrstate" runat="server" AutoPostBack="True" Width="150px" >
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>Vadodara</asp:ListItem>
                                <asp:ListItem>Ahmedabad</asp:ListItem>
                                <asp:ListItem>Surat</asp:ListItem>
                            </asp:DropDownList>
                            <asp:Label ID="Label2" runat="server"></asp:Label>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td class="auto-style12">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style5">City</td>
                <td class="auto-style14">
                    <asp:UpdatePanel ID="Up11" runat="server">
                        <ContentTemplate>
                            <asp:DropDownList ID="ddlstate" runat="server" AutoPostBack="True" 
                                Width="150px" DataSourceID="SqlDataSource2" DataTextField="City_Name" 
                                DataValueField="City_Name">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>Vadodara</asp:ListItem>
                                <asp:ListItem>Ahmedabad</asp:ListItem>
                                <asp:ListItem>Surat</asp:ListItem>
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                                ConnectionString="<%$ ConnectionStrings:dbcon %>" 
                                SelectCommand="SELECT [City_Name] FROM [City_master] WHERE ([City_Name] = @City_Name)">
                                <SelectParameters>
                                    <asp:ControlParameter ControlID="ddlrstate" Name="City_Name" 
                                        PropertyName="SelectedValue" Type="String" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td class="style5">Area</td>
                <td class="auto-style14">
                    <asp:UpdatePanel ID="Up3" runat="server">
                        <ContentTemplate>
                            <asp:DropDownList ID="ddlcity" runat="server" Width="150px" 
                                DataSourceID="SqlDataSource3" DataTextField="Area_Name" 
                                DataValueField="Area_Name" AutoPostBack="True">
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                                ConnectionString="<%$ ConnectionStrings:dbcon %>" 
                                SelectCommand="SELECT [Area_Name] FROM [Area_master]">
                            </asp:SqlDataSource>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td class="style5">Address</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txtaddess" runat="server" Height="75px" Width="194px" TextMode="MultiLine"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txtaddess" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>

                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">Pincode</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txtpincode" runat="server" Width="194px" MaxLength="9"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txtpincode" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">Mobile No.</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txtmn" runat="server" Width="194px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txtmn" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="Please Enter Only Mobile Number" ControlToValidate="txtmn" ForeColor="#CC0000" ValidationExpression="^[01]?[- .]?(\([2-9]\d{2}\)|[2-9]\d{2})[- .]?\d{3}[- .]?\d{4}$" Display="Dynamic"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">AlternetPhone No.</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txtpn" runat="server" Width="194px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txtpn" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ErrorMessage="Please Enter Only Phone Number" ControlToValidate="txtpn" ForeColor="#CC0000" ValidationExpression="^[01]?[- .]?(\([2-9]\d{2}\)|[2-9]\d{2})[- .]?\d{3}[- .]?\d{4}$" Display="Dynamic"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="style5">E-Mail</td>
                <td class="auto-style14">
                                <asp:TextBox ID="txtemail" runat="server" Width="194px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Please Fill This Field" ControlToValidate="txtemail" ForeColor="#CC0000" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator14" runat="server" ErrorMessage="Please Enter Valid Email Address" ControlToValidate="txtemail" ForeColor="#CC0000" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <table style="width: 100%;">
            <tr>
                <td class="auto-style4">
                    <asp:Label ID="lbldealer_certificate" runat="server" Font-Bold="True" 
                        Text="Certification Of Inspectoin To Be Issued By Approved RTO"></asp:Label>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <asp:UpdatePanel ID="up20" runat="server">
            <ContentTemplate>
                <table style="width: 100%;">
                    <tr>
                        <td class="auto-style6">Brand Of Vehicle</td>
                        <td class="auto-style7">
                            <asp:TextBox ID="txtbov" runat="server" Width="194px" ReadOnly="True"></asp:TextBox>
                        </td>
                        <td class="auto-style7"></td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Class Of Vehicle</td>
                        <td>
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddlcov" runat="server" Width="194px" AutoPostBack="true" OnSelectedIndexChanged="ddlcov_SelectedIndexChanged">
                                        <asp:ListItem>--Select--</asp:ListItem>
                                        <asp:ListItem>Moped</asp:ListItem>
                                        <asp:ListItem>Bike</asp:ListItem>
                                        <asp:ListItem>Car</asp:ListItem>
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">The Motor</td>
                        <td>
                            <asp:DropDownList ID="ddltm" runat="server" Width="194px">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>A New Vehicle</asp:ListItem>
                                <asp:ListItem>Ex. Army Vehicle</asp:ListItem>
                                <asp:ListItem>Imported Vehicle</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Type Of Body</td>
                        <td>
                            <asp:DropDownList ID="ddltob" runat="server" Width="194px">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>Mettal</asp:ListItem>
                                <asp:ListItem>Fiber</asp:ListItem>
                                <asp:ListItem>Mattel And Fiber</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Type Of Vehicle</td>
                        <td>
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>
                                    <asp:DropDownList ID="ddltov" runat="server" Width="194px" AutoPostBack="True">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Month And Year Of Manufacture</td>
                        <td>
                            <asp:TextBox ID="txtmayom" runat="server" Width="194px"></asp:TextBox>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Number Of Cylinder</td>
                        <td>
                            <asp:DropDownList ID="ddlnoc" runat="server" Width="194px" AutoPostBack="True">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>5</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Hourse Power</td>
                        <td>
                            <asp:TextBox ID="txthp" runat="server" Width="194px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txthp" Display="Dynamic" ErrorMessage="Please Fill This Field" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Chassis Number</td>
                        <td>
                            <asp:TextBox ID="txtcn" runat="server" Width="194px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtcn" Display="Dynamic" ErrorMessage="Please Fill This Field" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Engine Number</td>
                        <td>
                            <asp:TextBox ID="txten" runat="server" Width="194px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txten" Display="Dynamic" ErrorMessage="Please Fill This Field" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Seating Capcity</td>
                        <td>
                            <asp:DropDownList ID="ddlsc" runat="server" Width="194px">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Fuel Type</td>
                        <td>
                            <asp:DropDownList ID="ddlft" runat="server" Width="194px" AutoPostBack="True">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>Petrol</asp:ListItem>
                                <asp:ListItem>Diesel</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Color Of Body</td>
                        <td>
                            <asp:TextBox ID="txtcob" runat="server" style="margin-bottom: 0px" Width="194px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="txtcob" Display="Dynamic" ErrorMessage="Please Fill This Field" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style6">Insurance Company</td>
                        <td class="auto-style7">
                            <asp:TextBox ID="txtic" runat="server" Width="194px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="txtic" Display="Dynamic" ErrorMessage="Please Fill This Field" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                        </td>
                        <td class="auto-style7">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style6">Upload Owner Passport Size Photo</td>
                        <td class="auto-style7">
                            <asp:FileUpload ID="FileUpload1" runat="server" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" 
                                ControlToValidate="FileUpload1" Display="Dynamic" 
                                ErrorMessage="Please Upload User Passport Size Photo" ForeColor="Maroon"></asp:RequiredFieldValidator>
                        </td>
                        <td class="auto-style7">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style6">Upload Vehicle Front Photo</td>
                        <td class="auto-style7">
                            <asp:FileUpload ID="FileUpload2" runat="server" />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server" 
                                ControlToValidate="FileUpload2" Display="Dynamic" ErrorMessage="Please Upload " 
                                ForeColor="Maroon"></asp:RequiredFieldValidator>
                        </td>
                        <td class="auto-style7">&nbsp;</td>
                    </tr>
                </table>
            </ContentTemplate>
        </asp:UpdatePanel>
        <table style="width: 100%;">
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style10">&nbsp;</td>
                <td>Dealer Sign</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style10">&nbsp;</td>
                <td>
                            <asp:Label ID="Label3" runat="server"></asp:Label>
                </td>
            </tr>
        </table>
        <table style="width: 100%;">
            <tr>

                <td class="auto-style8">
                    <asp:Button ID="btnsubmit" runat="server" Font-Bold="True" Font-Size="20px" Height="42px" Text="Submit" Width="118px" OnClick="Button1_Click" />
                </td>
                <td>
                    <asp:Button ID="btncancel" runat="server" Font-Bold="True" Font-Size="20px" Height="42px" Style="margin-left: 0px" Text="Cancel" Width="118px" OnClick="btncancel_Click" />
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
</asp:Content>

