using Microsoft.AspNetCore.Mvc;
using TaoAPI.Entities;

namespace TaoAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ChuyenNganhController : ControllerBase
    {
        private readonly ApiDemoContext _con;

        public ChuyenNganhController(ApiDemoContext context)
        {
            _con = context;
        }

        // GET: api/ChuyenNganh
        [HttpGet]
        public IActionResult GetAll()
        {
            return Ok(_con.TblChuyenNganhs.ToList());
        }

        // GET: api/ChuyenNganh/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var cn = _con.TblChuyenNganhs.FirstOrDefault(x => x.MaCN == id);
            if (cn == null) return NotFound();
            return Ok(cn);
        }
    }
}
