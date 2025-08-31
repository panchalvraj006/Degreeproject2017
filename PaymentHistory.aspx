<%@ Page Title="" Language="C#" MasterPageFile="~/UserHome.master" AutoEventWireup="true" CodeFile="PaymentHistory.aspx.cs" Inherits="PaymentHistory" %>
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
      Vehicle Tow Pending Challan History<br />
  </div>
                 
                  <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                      BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" 
                      CellPadding="4" DataSourceID="SqlDataSource1" 
                      Width="878px" EmptyDataText="No Pending Challan" 
            onselectedindexchanged="GridView1_SelectedIndexChanged">
                      <Columns>
                          <asp:BoundField DataField="ChallanId" HeaderText="ChallanId" 
                              SortExpression="ChallanId" />
                          <asp:BoundField DataField="ChallanGDate" HeaderText="ChallanGDate" 
                              SortExpression="ChallanGDate" />
                          <asp:BoundField DataField="GenerateById" HeaderText="GenerateById" 
                              SortExpression="GenerateById" />
                          <asp:BoundField DataField="RtoOfficerName" HeaderText="RtoOfficerName" 
                              SortExpression="RtoOfficerName" />
                          <asp:BoundField DataField="VehicleNo" HeaderText="VehicleNo" 
                              SortExpression="VehicleNo" />
                          <asp:BoundField DataField="TowCharge" HeaderText="TowCharge" 
                              SortExpression="TowCharge" />
                          <asp:BoundField DataField="VehicleTowPlace" HeaderText="VehicleTowPlace" 
                              SortExpression="VehicleTowPlace" />
                          <asp:BoundField DataField="ChargeFor" HeaderText="ChargeFor" 
                              SortExpression="ChargeFor" />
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
                      
            SelectCommand="SELECT [ChallanId], [ChallanGDate], [GenerateById], [RtoOfficerName], [VehicleNo], [TowCharge], [VehicleTowPlace], [ChargeFor] FROM [VehicleTowCharge] WHERE (([VehicleNo] = @VehicleNo) AND ([Status] &lt;&gt; @Status))">
                      <SelectParameters>
                          <asp:SessionParameter Name="VehicleNo" SessionField="Vno" Type="String" />
                          <asp:Parameter DefaultValue="Paid" Name="Status" Type="String" />
                      </SelectParameters>
                  </asp:SqlDataSource>
            
      </div>
</asp:Content>

