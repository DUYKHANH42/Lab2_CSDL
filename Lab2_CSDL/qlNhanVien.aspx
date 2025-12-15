<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="Lab2_CSDL.qlNhanVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style type="text/css">
        .auto-style1 {
            text-align: center;
        }

        .panel {
            width: 700px;
            margin: auto;
        }

        .btnThem {
            margin: auto
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
        <div>
            <h2 class="auto-style1">QUẢN LÝ NHÂN VIÊN</h2>
        </div>

        <br />
        <asp:HyperLink ID="HyperLink2" ImageUrl="~/Images/Home.gif" NavigateUrl="~/Default.aspx" runat="server"></asp:HyperLink>
        <asp:Panel ID="Panel1" runat="server" CssClass="panel">
            <button type="button" class="btn btn-primary mb-2" data-toggle="modal" data-target="#modalThem">
                Thêm
            </button>
            <asp:GridView ID="gvNhanVien" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="dsNhanVien" CellPadding="3" DataKeyNames="MaNV" OnRowDeleted="gvNhanVien_RowDeleted" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px">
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
                    <asp:CommandField ShowEditButton="true" ButtonType="Button" EditText="Sửa" />
                    <asp:CommandField ShowDeleteButton="true" DeleteText="Xoá" ButtonType="Button" />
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
        <asp:SqlDataSource ID="dsNhanVien" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" SelectCommand="SELECT * FROM [NhanVien]" DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @MaNV" InsertCommand="INSERT INTO [NhanVien] ([HoNV], [TenNV], [Phai], [NgaySinh], [NoiSinh], [MaPhong]) VALUES (@HoNV, @TenNV, @Phai, @NgaySinh, @NoiSinh, @MaPhong)" UpdateCommand="UPDATE [NhanVien] SET [HoNV] = @HoNV, [TenNV] = @TenNV, [Phai] = @Phai, [NgaySinh] = @NgaySinh, [NoiSinh] = @NoiSinh, [MaPhong] = @MaPhong WHERE [MaNV] = @MaNV">
            <DeleteParameters>
                <asp:Parameter Name="MaNV" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="HoNV" Type="String" />
                <asp:Parameter Name="TenNV" Type="String" />
                <asp:Parameter Name="Phai" Type="Boolean" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="NoiSinh" Type="String" />
                <asp:Parameter Name="MaPhong" Type="Int32" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="HoNV" Type="String" />
                <asp:Parameter Name="TenNV" Type="String" />
                <asp:Parameter Name="Phai" Type="Boolean" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="NoiSinh" Type="String" />
                <asp:Parameter Name="MaPhong" Type="Int32" />
                <asp:Parameter Name="MaNV" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="dsPhongBan" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" SelectCommand="SELECT * FROM [Phong]"></asp:SqlDataSource>
             <div class="modal fade" id="modalThem">
            <div class="modal-dialog">
                <div class="modal-content">

                    <!-- Modal Header -->
                    <div class="modal-header">
                        <h4 class="modal-title">Thêm Nhân Viên Mới</h4>
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>

                    <!-- Modal body -->
                    <div class="modal-body">
                                <div class="form-group">
                                    <asp:Label runat="server" Text="Nhập họ:" CssClass="font-weight-bold"></asp:Label>
                                     <asp:RequiredFieldValidator ID="rfvHo" runat="server" ControlToValidate="txtHo" 
                                         Display="Dynamic"
                                         ErrorMessage="Họ không được rỗng"
                                         ForeColor="#FF3300">*</asp:RequiredFieldValidator>
                                    <asp:TextBox runat="server" ID="txtHo" CssClass="form-control"
                                        TextMode="SingleLine" placeholder="Nhập họ"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Label runat="server" Text="Nhập tên:" CssClass="font-weight-bold"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvTen" runat="server" ControlToValidate="txtTen" 
                                        Display="Dynamic"
                                        ErrorMessage="Tên không được rỗng"
                                        ForeColor="#FF3300">*</asp:RequiredFieldValidator>
                                    <asp:TextBox runat="server" ID="txtTen" CssClass="form-control"
                                        TextMode="SingleLine" placeholder="Nhập tên"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Label runat="server" Text="Giới tính:" CssClass="font-weight-bold"></asp:Label>
                                 <asp:RadioButtonList 
                                    ID="rblGioiTinh" 
                                    runat="server"
                                    RepeatLayout="Flow"
                                    RepeatDirection="Horizontal"
                                    CssClass="form-check">
                                    <asp:ListItem class="mr-3" Selected="True" Value="1">Nam</asp:ListItem>
                                    <asp:ListItem Value="0">Nữ</asp:ListItem>
                                </asp:RadioButtonList>
                                </div>

                                <div class="form-group">
                                    <asp:Label runat="server" Text="Ngày sinh:" CssClass="font-weight-bold"></asp:Label>
                                    <asp:RequiredFieldValidator ID="rfvNgaySinh" runat="server" ControlToValidate="txtNgaySinh" 
                                    Display="Dynamic"
                                    ErrorMessage="Vui lòng nhập ngày sinh"
                                    ForeColor="#FF3300">*</asp:RequiredFieldValidator>
                                    <asp:TextBox runat="server" ID="txtNgaySinh"
                                        CssClass="form-control" TextMode="Date"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Label runat="server" Text="Nơi sinh:" CssClass="font-weight-bold"></asp:Label>
                                     <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtNoiSinh" 
                                         Display="Dynamic"
                                         ErrorMessage="Vui lòng nhập nơi sinh"
                                         ForeColor="#FF3300">*</asp:RequiredFieldValidator>
                                    <asp:TextBox runat="server" ID="txtNoiSinh" CssClass="form-control"
                                        TextMode="SingleLine" placeholder="Nhập nơi sinh"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Label runat="server" Text="Phòng ban:" CssClass="font-weight-bold"></asp:Label>
                                    <asp:DropDownList ID="ddlPhongBan" runat="server"
                                        CssClass="form-control"
                                        DataSourceID="dsPhongBan"
                                        DataTextField="TenPhong"
                                        DataValueField="MaPhong">
                                    </asp:DropDownList>
                                </div>
                            </div>
                         <asp:ValidationSummary ID="vsLoi" runat="server" ForeColor="Red" />
                    <!-- Modal footer -->
                    <div class="modal-footer">
                        <asp:Button ID="btnThemMoi" runat="server" Text="Thêm Mới" CssClass="btn btn-primary" BorderColor="#3366FF" BorderStyle="Outset" OnClick="btnThemMoi_Click" />                     
                        <button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
                    </div>

                </div>
            </div>
        </div>
        
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    </form>

</body>
<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
<%--<script src="js/NhanVien.js"></script>--%>
</html>
