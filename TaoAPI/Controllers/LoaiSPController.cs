using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using TaoAPI.Entities;

namespace TaoAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class LoaiSPController : ControllerBase
    {
        private readonly ApiDemoContext _con;

        public LoaiSPController(ApiDemoContext context)
        {
            _con = context;
        }
        [HttpGet]
        public IActionResult GetAll()
        {
            return Ok(_con.TblLoaiSps.ToList());
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var loaiSp = _con.TblLoaiSps.FirstOrDefault(x => x.MaLoai == id);
            if (loaiSp == null)
            {
                return NotFound();
            }
            return Ok(loaiSp);
        }
        [HttpPost]
        public IActionResult Create(LoaiSPModel loaiModel)
        {
            try
            {
                var loai = new TblLoaiSp
                {
                    TenLoai = loaiModel.LoaiName
                };
                //_con.Add(loai);
                _con.TblLoaiSps.Add(loai);
                _con.SaveChanges();
                return Ok(loai);
            }
            catch (Exception ex)
            {
                return BadRequest();
            }
        }
        [HttpDelete("{id}")] // Tham số {id} trên URL sẽ được truyền vào biến string id
        public IActionResult Delete(int  id)
        {
            try
            {
                var loai = _con.TblLoaiSps.FirstOrDefault(x => x.MaLoai == id);
                if (loai == null)
                {
                    return NotFound(new { message = "Không có mã SP: " + id });
                }
                _con.TblLoaiSps.Remove(loai);
                _con.SaveChanges();
                return Ok(new { message = "Xóa thành công loại SP mã: " + id });
            }
            catch (Exception ex)
            {
                // Lỗi loại SP đang có các sản phẩm con (ràng buộc khóa ngoại)
                return BadRequest(new
                {
                    message = "Không thể xóa loại sản phẩm này.",
                    error = ex.Message
                });
            }
        }
        [HttpPut]
        public IActionResult Update(LoaiSPModel loaiModel)
        {
            try
            {
                // 1. Tìm đối tượng cũ trong Database
                var loai = _con.TblLoaiSps.FirstOrDefault(x => x.MaLoai ==
                loaiModel.LoaiId);
                if (loai == null)
                {
                    return NotFound(new { message = "Không có: " + loaiModel.LoaiId });
                }
                loai.TenLoai = loaiModel.LoaiName;
                _con.TblLoaiSps.Update(loai);
                _con.SaveChanges();
                return Ok(loai);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = "Thất bại", error = ex.Message });
            }
        }
    }
}
