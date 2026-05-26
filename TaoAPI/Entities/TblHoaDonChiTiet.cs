namespace TaoAPI.Entities;

public partial class TblHoaDonChiTiet
{
    public int MaHdCt { get; set; }

    public int MaHd { get; set; }

    public int MaDt { get; set; }

    public int SoLuong { get; set; }

    public decimal DonGia { get; set; }

    public virtual TblHoaDon MaHdNavigation { get; set; } = null!;

    public virtual TblDienThoai MaDtNavigation { get; set; } = null!;
}

