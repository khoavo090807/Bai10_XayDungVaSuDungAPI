using System;
using System.Collections.Generic;

namespace TaoAPI.Entities;

public partial class TblHoaDon
{
    public int MaHd { get; set; }

    public int UserId { get; set; }

    public decimal TongTien { get; set; }

    public DateTime NgayTao { get; set; }

    public virtual ICollection<TblHoaDonChiTiet> TblHoaDonChiTiets { get; set; } = new List<TblHoaDonChiTiet>();
}

