using System;
using System.Collections.Generic;

namespace TaoAPI.Entities;

public partial class TblLoaiSp
{
    public int MaLoai { get; set; }

    public string TenLoai { get; set; } = null!;

    public virtual ICollection<TblSanPham> TblSanPhams { get; set; } = new List<TblSanPham>();
}
