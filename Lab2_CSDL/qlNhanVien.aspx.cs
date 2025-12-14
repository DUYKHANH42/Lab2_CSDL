using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab2_CSDL
{
    public partial class qlNhanVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnThemMoi_Click(object sender, EventArgs e)
        {
            try
            {

            string honv = txtHo.Text;
            string tenv = txtTen.Text;
            string ngaysinhStr = txtNgaySinh.Text;
            string noisinh = txtNoiSinh.Text;
            string maphong = ddlPhongBan.SelectedValue;
            bool phai = rblGioiTinh.SelectedValue == "1";
            DateTime ngaySinh = DateTime.Parse(ngaysinhStr);
            dsNhanVien.InsertParameters["honv"].DefaultValue = honv;
            dsNhanVien.InsertParameters["tennv"].DefaultValue= tenv;
            dsNhanVien.InsertParameters["ngaysinh"].DefaultValue = ngaysinhStr;
            dsNhanVien.InsertParameters["noisinh"].DefaultValue = noisinh;
             dsNhanVien.InsertParameters["Phai"].DefaultValue = phai.ToString();
                dsNhanVien.InsertParameters["maphong"].DefaultValue = maphong;
            dsNhanVien.Insert();
            gvNhanVien.DataBind();
                ScriptManager.RegisterStartupScript(this, GetType(), "success",
                "Swal.fire({ " +
                "icon: 'success', " +
                "title: 'Thành công', " +
                "text: 'Thêm nhân viên mới thành công!', " +
                "confirmButtonText: 'Đóng', " +
                "showCloseButton: true " +
                "});",
                true);
            }
            catch (Exception) {
                ScriptManager.RegisterStartupScript(this, GetType(), "error",
                "Swal.fire({ " +
                "icon: 'error', " +
                "title: 'Lỗi', " +
                "text: 'Thêm nhân viên thất bại!', " +
                "confirmButtonText: 'Đóng', " +
                "showCloseButton: true "+
                "});",
                true);

            }
        }

        protected void gvNhanVien_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "delSuccess",
       "Swal.fire({ icon:'success', title:'Đã xoá', text:'Xoá nhân viên thành công!', confirmButtonText:'Đóng' });",
       true);
        }
    }
}