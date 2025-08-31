<%@ Page Title="" Language="C#" MasterPageFile="~/UserHome.master" AutoEventWireup="true" CodeFile="REgisterVehicleHistory.aspx.cs" Inherits="PaymentHistory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style type="text/css">
        .style1
        {
            font-size: x-large;
            color: #FF3300;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div style="height:auto; width:80%;">
  <div style="height:auto; width:80%;" class="style1">
      Vehicle Registration Details<br />
  </div>
                 
                  <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                      BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" 
                      CellPadding="4" DataSourceID="SqlDataSource1" 
                      Width="878px" EmptyDataText="No Pending Challan" 
            onselectedindexchanged="GridView1_SelectedIndexChanged">
                      <Columns>
                          <asp:BoundField DataField="RCbookNo" HeaderText="RCbookNo" 
                              SortExpression="RCbookNo" />
                          <asp:BoundField DataField="Purchase_Date" HeaderText="Purchase_Date" 
                              SortExpression="Purchase_Date" />
                          <asp:BoundField DataField="Ownar_Name" HeaderText="Ownar_Name" 
                              SortExpression="Ownar_Name" />
                          <asp:BoundField DataField="Registration_City" HeaderText="Registration_City" 
                              SortExpression="Registration_City" />
                          <asp:BoundField DataField="State" HeaderText="State" 
                              SortExpression="State" />
                          <asp:BoundField DataField="Mobile_No" HeaderText="Mobile_No" 
                              SortExpression="Mobile_No" />
                          <asp:BoundField DataField="Vehicle_Number" HeaderText="Vehicle_Number" 
                              SortExpression="Vehicle_Number" />
                          <asp:BoundField DataField="Vehicle_Type" HeaderText="Vehicle_Type" 
                              SortExpression="Vehicle_Type" />
                      </Columns>
                      <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
                      <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" 
                          Font-Size="8pt" />
                      <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
                      <RowStyle BackColor="White" ForeColor="#330099" Font-Size="8pt" />
                      <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
                      <SortedAscendingCellStyle BackColor="#FEFCEB" />
                      <SortedAscendingHeaderStyle BackColor="#AF0101" />
                      <SortedDescendingCellStyle BackColor="#F6F0C0" />
                      <SortedDescendingHeaderStyle BackColor="#7E0000" />
                  </asp:GridView>
                  <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                      ConnectionString="<%$ ConnectionStrings:db %>" 
                      
            
            
            
            
            SelectCommand="SELECT [RCbookNo], [Purchase_Date], [Ownar_Name], [Registration_City], [State], [Mobile_No], [Vehicle_Number], [Vehicle_Type] FROM [Vehicle_Registration] WHERE ([Vehicle_Number] = @Vehicle_Number)">
                      <SelectParameters>
                          <asp:SessionParameter Name="Vehicle_Number" SessionField="Vno" Type="String" />
                      
                      </SelectParameters>
                  </asp:SqlDataSource>
            
      </div>
</asp:Content>

