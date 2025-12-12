<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Lab2_CSDL.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        <h2 class="auto-style1"> DEMO QUẢN LÝ NHÂN VIÊN</h2>
        </div>
        <hr />
        <div style="width:300px; margin:auto">
        <asp:Panel ID="Panel1" runat="server" GroupingText="Chức năng" Width="100%" CssClass="auto-style1">
            <asp:HyperLink ID="HyperLink1" ImageUrl="~/Images/icon_users.gif" NavigateUrl="~/qlNhanVien.aspx" runat="server">Nhân Viên</asp:HyperLink>
            <asp:HyperLink ID="hlNhanVien"  NavigateUrl="~/qlNhanVien.aspx" runat="server"> Quản Lý Nhân Viên</asp:HyperLink>
            <br />
            <asp:HyperLink ID="HyperLink2"  ImageUrl="~/Images/Group.gif" NavigateUrl="~/qlPhongBan.aspx" runat="server">Phòng Ban</asp:HyperLink>
            <asp:HyperLink ID="hlPhongBan"  NavigateUrl="~/qlPhongBan.aspx" runat="server">Quản Lý Phòng Ban</asp:HyperLink>
        </asp:Panel>
            
        </div>
    </form>
</body>
</html>
