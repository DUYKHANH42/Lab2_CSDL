<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlPhongBan.aspx.cs" Inherits="Lab2_CSDL.qlPhongBan" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            text-align: center;
        }
        .panel{
            width:700px;
            margin:auto;
        }
        
        .panel2{
            width:200px;
            margin:auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2 class="auto-style1">QUẢN LÝ PHÒNG BAN</h2>
        </div>
        <asp:Panel ID="Panel1" runat="server" CssClass="panel2">
            <asp:DropDownList ID="ddlPhongBan" AutoPostBack="true" Width="100%"  DataSourceID="dsPhongBan" runat="server" DataTextField="TenPhong" DataValueField="MaPhong"
                style="text-align: center; margin:auto"></asp:DropDownList>
        </asp:Panel>
        <br />
        <asp:HyperLink ID="HyperLink2" ImageUrl="~/Images/Home.gif" NavigateUrl="~/Default.aspx" runat="server"></asp:HyperLink>

          <asp:Panel ID="Panel2" runat="server" CssClass="panel">
              <asp:GridView ID="gvNhanVien" Width="100%" runat="server" AutoGenerateColumns="False" DataKeyNames="MaNV" DataSourceID="dsNhanVien" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" EmptyDataText="Không có nhân viên ">
                  <Columns>
                        <asp:BoundField DataField="MaNV" HeaderText="Mã nhân viên" InsertVisible="False" ReadOnly="True" SortExpression="MaNV" />
                      <asp:BoundField DataField="HoNV" HeaderText="Họ nhân viên" SortExpression="HoNV" />
                      <asp:BoundField DataField="TenNV" HeaderText="Tên nhân viên" SortExpression="TenNV" />
                        <asp:TemplateField HeaderText="Phái" SortExpression="Phai">
                        <ItemTemplate>
                            <%# (Eval("Phai").ToString() == "True") ? "Nam" : "Nữ" %>
                        </ItemTemplate>
                       </asp:TemplateField>
                      <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" SortExpression="NgaySinh" DataFormatString="{0:dd/MM/yyyy}" />
                      <asp:BoundField DataField="NoiSinh" HeaderText="Nơi sinh" SortExpression="NoiSinh" />
                      <asp:BoundField DataField="MaPhong" HeaderText="Mã phòng" SortExpression="MaPhong" />
                      <asp:CommandField ShowDeleteButton="true" ButtonType="Button" DeleteText="Xoá" />
                  </Columns>
                  <FooterStyle BackColor="White" ForeColor="#000066" />
                  <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                  <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                  <RowStyle ForeColor="#000066" />
                  <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                  <SortedAscendingCellStyle BackColor="#F1F1F1" />
                  <SortedAscendingHeaderStyle BackColor="#007DBB" />
                  <SortedDescendingCellStyle BackColor="#CAC9C9" />
                  <SortedDescendingHeaderStyle BackColor="#00547E" />
              </asp:GridView>
        </asp:Panel>

        <asp:SqlDataSource ID="dsPhongBan" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" SelectCommand="SELECT * FROM [Phong]"></asp:SqlDataSource>
        <asp:SqlDataSource ID="dsNhanVien" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" SelectCommand="SELECT * FROM [NhanVien] WHERE ([MaPhong] = @MaPhong)">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlPhongBan" Name="MaPhong" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
