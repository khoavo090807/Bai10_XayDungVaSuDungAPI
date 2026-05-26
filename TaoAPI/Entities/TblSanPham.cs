using System;
using System.Collections.Generic;

namespace TaoAPI.Entities;

public partial class TblSanPham
{
    public int MaSp { get; set; }

    public string TenSp { get; set; } = null!;

    public int SoLuong { get; set; }

    public int MaLoai { get; set; }

    public virtual TblLoaiSp MaLoaiNavigation { get; set; } = null!;
}
