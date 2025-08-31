<%@ Page Title="" Language="C#" MasterPageFile="~/User.master" AutoEventWireup="true" CodeFile="PublicView.aspx.cs" Inherits="Default2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style type="text/css">
        .style87
        {
            height:60px;
            width:155px;
            padding:5px;
        }
        .style88
        {
            width: 54px;
        }
        .style89
        {
            background-color:#F7FAB3;
            font-weight: 700;
            width: 44px;
        }
        .style90
        {
            width: 56px;
        }
        .style97
        {
            width: 278px;
        }
        .style98
        {
            width: 87px;
        }
        .style99
        {
            border-style: solid;
            border-width: 3px;
            padding: 1px 4px;
width: 529px;
        }
        .style100
        {
            font-size: x-large;
        }
        .style102
        {
            border-style: solid;
            border-width: 3px;
            padding: 1px 4px;
            color: #CC0000;
            font-size: 13pt;
        }
        .style103
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            width: 280px;
        }
        .style104
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            font-size: xx-large;
            color: #CC0000;
            width: 242px;
        }
        .style105
        {
            font-size: 12pt;
            color: #000066;
        }
        .style106
        {
            font-size: 12pt;
            color: #006600;
        }
        .style107
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            width: 280px;
            color: #FF0000;
            font-size: 12pt;
        }
        .style108
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            font-size: 12pt;
            color: #FF0000;
            width: 364px;
        }
        .style109
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            font-size: 12pt;
            color: #000066;
            width: 242px;
        }
        .style112
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            width: 364px;
        }
        .style113
        {
            border-style: solid;
            border-width: 2px;
            padding: 1px 4px;
            font-size: 12pt;
            color: #006600;
            width: 364px;
        }
        .auto-style1 {
            width: 70px;
            height: 52px;
        }
        .auto-style2 {
            width: 7px;
            height: 52px;
        }
        .auto-style3 {
            width: 14px;
            height: 52px;
        }
        .auto-style4 {
            width: 56px;
            height: 52px;
        }
        .auto-style5 {
            width: 87px;
            height: 52px;
        }
        .auto-style6 {
            width: 278px;
            height: 52px;
        }
        </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
  
 
<table style="width:1000px; height: auto; border:3 none Blue; margin-left:150px ">
      <tr><td class="style99">
          <asp:Image ID="Image74" runat="server" Height="75px" 
              ImageUrl="~/Styles/INOX.jpg" Width="150px" />
              <asp:Image ID="Image75" runat="server" Height="75px" 
                  ImageUrl="~/Styles/THEDIGITALPARKING.COM.jpg" Width="150px" />
              <asp:Image ID="Image76" runat="server" Height="75px" 
                  ImageUrl="~/Styles/Bfm.jpg" Width="150px" />
          </td>
          <td class="style102">
              Area Id:<asp:Label ID="Label43" runat="server" 
                  Text="Label"></asp:Label>
          </td>
          <td class="style102">
              Area Name:<asp:Label ID="Label44" runat="server" Text="Label"></asp:Label>
          </td>
          </tr>
</table>
<table style="width:1000px; height: auto; border:3 none Blue; margin-left:150px ">
     <tr>
            <td class="style104" rowspan="2">
                <span class="style100">Ground Floor Parking</span> </td>
            <td class="style103" rowspan="2">
                <strong><span class="style106">Avalilable Four Wheel Parking :<asp:Label ID="Label5" runat="server" 
                    Text="Label"></asp:Label>
                </span>
                </strong></td>
            <td class="style112">
                <strong><span class="style105">Total Two Wheel Parking :<asp:Label ID="Label12" runat="server" 
                    Text="Label"></asp:Label>
                </span>
                </strong></td>
        </tr>
        <tr>
            <td class="style113">
                Avalilable Four Wheel Parking :<asp:Label ID="Label19" runat="server" 
                    Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style109" rowspan="3">
                <strong>Total Four Wheel Parking :<asp:Label ID="Label26" runat="server" 
                    Text="Label"></asp:Label>
                </strong></td>
            <td class="style107" rowspan="3">
                <strong>Booked Four Wheel Parking:<asp:Label ID="Label33" runat="server" 
                    Text="Label"></asp:Label>
                </strong></td>
            <td class="style108" rowspan="3">
                <strong>Booked Four Wheel Parking:<asp:Label ID="Label40" runat="server" 
                    Text="Label"></asp:Label>
                </strong></td>
        </tr>
</table>
<table style="width:1000px; height: auto; border:3 none Blue; margin-left:150px ">
      <tr><td>
          <asp:Image ID="Image72" runat="server" Height="50px" 
              ImageUrl="~/Styles/VRoad.jpg" Width="969px" />
          </td>
          </tr>
</table>
  <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
<table style="width:1000px; height: auto; border:3 none Blue; margin-left:150px ">
      <tr>
      <td class="style87" colspan="2">
          <strong style="color: #FF0000; font-size: 14pt">LANE NO :1</strong></td>
      <td class="style88">
          &nbsp;</td>
          <td class="style89" colspan="2">
              <strong style="color: #FF0000; font-size: 14pt">LANE NO :2</strong></td>
      
           <td class="style87" colspan="2">
               <strong style="color: #FF0000; font-size: 14pt">LANE NO :3</strong></td>
         <td class="style90">
             &nbsp;</td>
          <td class="style89" colspan="2">
              <strong style="color: #FF0000; font-size: 14pt">LANE NO :4</strong></td>
           <td class="style90">
               &nbsp;</td>
           <td class="style89" colspan="2">
               <strong style="color: #FF0000; font-size: 14pt">LANE NO :5</strong></td>
           <td class="style98">
               &nbsp;</td>
           <td class="style89" colspan="2">
               <strong style="color: #FF0000; font-size: 14pt">LANE NO :6</strong></td>
      </tr>
      <tr>
      <td class="style87">
          <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              <asp:Label ID="Label1" runat="server" Text="1"></asp:Label>
          </td>
      <td class="style88">
          <asp:Image ID="Image2" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              7</td>
      <td class="style87">
          <asp:Image ID="Image3" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="style87">
          <asp:Image ID="Image5" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              13</td>
         <td class="style90">
          <asp:Image ID="Image6" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              17</td>
      <td class="style87">
          <asp:Image ID="Image4" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="style90">
          <asp:Image ID="Image8" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               23</td>
      <td class="style87">
          <asp:Image ID="Image9" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="style98">
          <asp:Image ID="Image10" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               29</td>
      <td class="style97">
          <asp:Image ID="Image11" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
         <tr>
      <td class="auto-style1">
          <asp:Image ID="Image13" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="auto-style2">
              2</td>
      <td class="auto-style3">
          <asp:Image ID="Image14" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="auto-style2">
              8</td>
      <td class="auto-style1">
          <asp:Image ID="Image15" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="auto-style1">
          <asp:Image ID="Image16" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="auto-style2">
              14</td>
         <td class="auto-style4">
          <asp:Image ID="Image17" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="auto-style2">
              18</td>
      <td class="auto-style1">
          <asp:Image ID="Image18" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="auto-style4">
          <asp:Image ID="Image20" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="auto-style2">
               24</td>
      <td class="auto-style1">
          <asp:Image ID="Image21" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="auto-style5">
          <asp:Image ID="Image22" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="auto-style2">
               30</td>
      <td class="auto-style6">
          <asp:Image ID="Image23" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
         <tr>
      <td class="style87">
          <asp:Image ID="Image25" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              3</td>
      <td class="style88">
          <asp:Image ID="Image26" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              9</td>
      <td class="style87">
          <asp:Image ID="Image27" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="style87">
          <asp:Image ID="Image28" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              15</td>
         <td class="style90">
          <asp:Image ID="Image29" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              19</td>
      <td class="style87">
          <asp:Image ID="Image30" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="style90">
          <asp:Image ID="Image32" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               25</td>
      <td class="style87">
          <asp:Image ID="Image33" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="style98">
          <asp:Image ID="Image34" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               31</td>
      <td class="style97">
          <asp:Image ID="Image35" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
         <tr>
      <td class="style87">
          <asp:Image ID="Image37" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              4</td>
      <td class="style88">
          <asp:Image ID="Image38" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              10</td>
      <td class="style87">
          <asp:Image ID="Image39" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="style87">
          <asp:Image ID="Image40" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              16</td>
         <td class="style90">
          <asp:Image ID="Image41" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              20</td>
      <td class="style87">
          <asp:Image ID="Image42" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="style90">
          <asp:Image ID="Image44" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               26</td>
      <td class="style87">
          <asp:Image ID="Image45" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="style98">
          <asp:Image ID="Image46" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               32</td>
      <td class="style97">
          <asp:Image ID="Image47" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
          <tr>
      <td class="style87">
          <asp:Image ID="Image49" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              5</td>
      <td class="style88">
          <asp:Image ID="Image50" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              11</td>
      <td class="style87">
          <asp:Image ID="Image51" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="style87">
          <asp:Image ID="Image52" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              17</td>
         <td class="style90">
          <asp:Image ID="Image53" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              21</td>
      <td class="style87">
          <asp:Image ID="Image54" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="style90">
          <asp:Image ID="Image56" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               27</td>
      <td class="style87">
          <asp:Image ID="Image57" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="style98">
          <asp:Image ID="Image58" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               33</td>
      <td class="style97">
          <asp:Image ID="Image59" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
         <tr>
      <td class="style87">
          <asp:Image ID="Image61" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              6</td>
      <td class="style88">
          <asp:Image ID="Image62" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              12</td>
      <td class="style87">
          <asp:Image ID="Image63" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
      
           <td class="style87">
          <asp:Image ID="Image64" runat="server" Height="50px" ImageUrl="~/Styles/FG.png" 
              Width="100px" />
          </td>
          <td class="style89">
              18</td>
         <td class="style90">
          <asp:Image ID="Image65" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
          <td class="style89">
              22</td>
      <td class="style87">
          <asp:Image ID="Image66" runat="server" Height="50px" ImageUrl="~/Styles/G.png" 
              Width="100px" />
          </td>
           <td class="style90">
          <asp:Image ID="Image68" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               28</td>
      <td class="style87">
          <asp:Image ID="Image69" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
           <td class="style98">
          <asp:Image ID="Image70" runat="server" Height="50px" 
              ImageUrl="~/Styles/HRoad.jpg" Width="56px" />
          </td>
           <td class="style89">
               34</td>
      <td class="style97">
          <asp:Image ID="Image71" runat="server" Height="50px" ImageUrl="~/Styles/RBG.png" 
              Width="100px" />
          </td>
      </tr>
        </table>

        </ContentTemplate>
    </asp:UpdatePanel>
      <table style="width:1000px; height: auto; border:3 none Blue; margin-left:150px ">
      <tr><td>
          <asp:Image ID="Image73" runat="server" Height="50px" 
              ImageUrl="~/Styles/VRoad.jpg" Width="980px" />
          </td>
</table>

   
</asp:Content>

