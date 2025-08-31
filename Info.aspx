<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="Info.aspx.cs" Inherits="Info" %>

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
        height: 19px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
                <div style=" height:300px ; width :1000px ; margin-left:150px">

                    <table style="width: 100%; height: 298px;">
                        <tbody class="style3">
                        <tr>
                            <td class="style4">
                                </td>
                        </tr>
                        <tr>
                            <td class="style2">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                                    DataSourceID="SqlDataSource1" Height="197px" Width="995px" 
                                    HorizontalAlign="Left">
                                    <Columns>
                                        <asp:BoundField DataField="RequestId" HeaderText="RequestId" 
                                            SortExpression="RequestId" />
                                        <asp:BoundField DataField="ServiceName" HeaderText="ServiceName" 
                                            SortExpression="ServiceName" />
                                        <asp:BoundField DataField="Fullname" HeaderText="Fullname" 
                                            SortExpression="Fullname" />
                                        <asp:BoundField DataField="Servicefor" HeaderText="Servicefor" 
                                            SortExpression="Servicefor" />
                                        <asp:BoundField DataField="SourceLocation" HeaderText="SourceLocation" 
                                            SortExpression="SourceLocation" />
                                        <asp:BoundField DataField="Destination" HeaderText="Destination" 
                                            SortExpression="Destination" />
                                        <asp:BoundField DataField="Datefor" HeaderText="Datefor" 
                                            SortExpression="Datefor" />
                                        <asp:BoundField DataField="Status" HeaderText="Status" 
                                            SortExpression="Status" />
                                    </Columns>
                                    <HeaderStyle HorizontalAlign="Left" />
                                </asp:GridView>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                    ConnectionString="<%$ ConnectionStrings:db %>" 
                                    SelectCommand="SELECT [RequestId], [ServiceName], [Fullname], [Servicefor], [SourceLocation], [Destination], [Datefor], [Status] FROM [Transportinfo] WHERE ([Email] = @Email)">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="Email" SessionField="email" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </td>
                        </tr>
                        <tr>
                            <td class="style2">
                                &nbsp;</td>
                        </tr>
                    </table>

                </div>
</asp:Content>

