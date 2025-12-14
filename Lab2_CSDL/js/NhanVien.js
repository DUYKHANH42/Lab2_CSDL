function confirmDelete(btn) {
    Swal.fire({
        title: 'Xác nhận xoá?',
        text: 'Bạn có chắc muốn xoá nhân viên này?',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonText: 'Xoá',
        cancelButtonText: 'Huỷ'
    }).then((result) => {
        if (result.isConfirmed) {
            btn.onclick = null; // bỏ chặn
            btn.click();        // cho GridView xử lý Delete
        }
    });

    return false; 
}
