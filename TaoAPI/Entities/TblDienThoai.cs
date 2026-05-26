using System;
using System.Collections.Generic;

namespace TaoAPI.Entities;

public partial class TblDienThoai
{
    public int MaDt { get; set; }

    public string TenDt { get; set; } = null!;

    public int Gia { get; set; }

    public string? Anh { get; set; }

    public string? MoTa { get; set; }
}
