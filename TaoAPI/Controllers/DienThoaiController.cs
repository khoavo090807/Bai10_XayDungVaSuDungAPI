using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using TaoAPI.Entities;

namespace TaoAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class DienThoaiController : ControllerBase
    {
        private readonly ApiDemoContext _con;

        public DienThoaiController(ApiDemoContext context)
        {
            _con = context;
        }

        [HttpGet]
        public IActionResult GetAll()
        {
            return Ok(_con.TblDienThoais.ToList());
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var dt = _con.TblDienThoais.FirstOrDefault(x => x.MaDt == id);
            if (dt == null)
            {
                return NotFound();
            }
            return Ok(dt);
        }
    }
}
