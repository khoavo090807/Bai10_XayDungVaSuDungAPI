using System;
using System.Collections.Generic;

namespace TaoAPI.Entities;

public partial class TblChuyenNganh
{
    public int MaCN { get; set; }

    public string TenCN { get; set; } = null!;

    public string? MoTa { get; set; }
}
