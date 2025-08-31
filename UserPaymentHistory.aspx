<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="UserPaymentHistory.aspx.cs" Inherits="PaymentHistory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Head" Runat="Server">
    <style type="text/css">
        .style1
        {
            font-size: x-large;
            color: #FF3300;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="height:auto; width:95%; margin-left:150px">
  <div style="height:auto; width:80%;" class="style1">
      Vehicle Parking Payment History<br />
  </div>
                 
                  <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                      BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" 
                      CellPadding="4" DataSourceID="SqlDataSource1" 
                      Width="878px" EmptyDataText="No Pending Challan" 
            onselectedindexchanged="GridView1_SelectedIndexChanged">
                      <Columns>
                          <asp:BoundField DataField="PaymentId" HeaderText="PaymentId" 
                              SortExpression="PaymentId" />
                          <asp:BoundField DataField="PaymentDate" HeaderText="PaymentDate" 
                              SortExpression="PaymentDate" />
                          <asp:BoundField DataField="VehicleNo" HeaderText="VehicleNo" 
                              SortExpression="VehicleNo" />
                          <asp:BoundField DataField="InTime" HeaderText="InTime" 
                              SortExpression="InTime" />
                          <asp:BoundField DataField="AreaId" HeaderText="AreaId" 
                              SortExpression="AreaId" />
                          <asp:BoundField DataField="ParkingNo" HeaderText="ParkingNo" 
                              SortExpression="ParkingNo" />
                          <asp:BoundField DataField="ParkingType" HeaderText="ParkingType" 
                              SortExpression="ParkingType" />
                          <asp:BoundField DataField="OutTime" HeaderText="OutTime" 
                              SortExpression="OutTime" />
                          <asp:BoundField DataField="ParkingCharge" HeaderText="ParkingCharge" 
                              SortExpression="ParkingCharge" />
                          <asp:BoundField DataField="Status" HeaderText="Status" 
                              SortExpression="Status" />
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
                      
            
            
            SelectCommand="SELECT [PaymentId], [PaymentDate], [VehicleNo], [InTime], [AreaId], [ParkingNo], [ParkingType], [OutTime], [ParkingCharge], [Status] FROM [VehicleParkingPaymentInfo] WHERE ([VehicleNo] = @VehicleNo)">
                      <SelectParameters>
                          <asp:SessionParameter Name="VehicleNo" SessionField="Vno" Type="String" />
                      
                      </SelectParameters>
                  </asp:SqlDataSource>
            
      </div>
</asp:Content>

