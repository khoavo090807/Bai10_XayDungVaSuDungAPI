using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using TaoAPI.Entities;

namespace TaoAPI.Controllers;

[Route("api/[controller]")]
[ApiController]
public class HoaDonController : ControllerBase
{
    private readonly ApiDemoContext _context;

    public HoaDonController(ApiDemoContext context)
    {
        _context = context;
    }

    public sealed class CreateHoaDonRequest
    {
        public int UserId { get; set; }
        public List<CreateHoaDonItem> Items { get; set; } = new();
    }

    public sealed class CreateHoaDonItem
    {
        public int MaDt { get; set; }
        public int Quantity { get; set; } = 1;
    }

    [HttpPost]
    public async Task<IActionResult> Create(CreateHoaDonRequest req)
    {
        if (req.UserId <= 0) return BadRequest(new { message = "UserId không hợp lệ" });
        if (req.Items.Count == 0) return BadRequest(new { message = "Giỏ hàng trống" });
        if (req.Items.Any(i => i.MaDt <= 0 || i.Quantity <= 0))
            return BadRequest(new { message = "Sản phẩm/ số lượng không hợp lệ" });

        // Auto-create invoice tables if the user hasn't run SQLQuery1.sql yet.
        await _context.Database.ExecuteSqlRawAsync(@"
IF OBJECT_ID('dbo.tblHoaDon', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.tblHoaDon
    (
        MaHD     INT IDENTITY(1,1) PRIMARY KEY,
        UserId   INT           NOT NULL,
        TongTien DECIMAL(18,2) NOT NULL,
        NgayTao  DATETIME      NOT NULL DEFAULT GETDATE()
    );
END

IF OBJECT_ID('dbo.tblHoaDonChiTiet', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.tblHoaDonChiTiet
    (
        MaHDCT  INT IDENTITY(1,1) PRIMARY KEY,
        MaHD    INT NOT NULL,
        MaDT    INT NOT NULL,
        SoLuong INT NOT NULL,
        DonGia  DECIMAL(18,2) NOT NULL,
        CONSTRAINT FK_tblHoaDonChiTiet_tblHoaDon
            FOREIGN KEY (MaHD) REFERENCES dbo.tblHoaDon(MaHD) ON DELETE CASCADE,
        CONSTRAINT FK_tblHoaDonChiTiet_tblDienThoai
            FOREIGN KEY (MaDT) REFERENCES dbo.tblDienThoai(MaDT)
    );
END
");

        var phoneIds = req.Items.Select(i => i.MaDt).Distinct().ToList();
        var phones = await _context.TblDienThoais
            .Where(p => phoneIds.Contains(p.MaDt))
            .ToListAsync();

        if (phones.Count != phoneIds.Count)
            return BadRequest(new { message = "Có sản phẩm không tồn tại" });

        decimal total = 0;
        foreach (var item in req.Items)
        {
            var phone = phones.First(p => p.MaDt == item.MaDt);
            total += (decimal)phone.Gia * item.Quantity;
        }

        var hd = new TblHoaDon
        {
            UserId = req.UserId,
            TongTien = total,
            NgayTao = DateTime.Now
        };
        _context.TblHoaDons.Add(hd);
        await _context.SaveChangesAsync();

        foreach (var item in req.Items)
        {
            var phone = phones.First(p => p.MaDt == item.MaDt);
            _context.TblHoaDonChiTiets.Add(new TblHoaDonChiTiet
            {
                MaHd = hd.MaHd,
                MaDt = item.MaDt,
                SoLuong = item.Quantity,
                DonGia = (decimal)phone.Gia
            });
        }

        await _context.SaveChangesAsync();

        return Ok(new { maHd = hd.MaHd, tongTien = hd.TongTien, ngayTao = hd.NgayTao });
    }

    [HttpGet]
    public async Task<IActionResult> GetAll()
    {
        var list = await _context.TblHoaDons
            .OrderByDescending(x => x.MaHd)
            .Take(50)
            .ToListAsync();
        return Ok(list);
    }

    [HttpGet("{id:int}")]
    public async Task<IActionResult> GetById(int id)
    {
        var hd = await _context.TblHoaDons.FirstOrDefaultAsync(x => x.MaHd == id);
        if (hd == null) return NotFound();
        var details = await _context.TblHoaDonChiTiets
            .Where(x => x.MaHd == id)
            .ToListAsync();
        return Ok(new { hoaDon = hd, chiTiet = details });
    }
}
