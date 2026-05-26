using System.ComponentModel.DataAnnotations;

namespace TaoAPI
{
    public class LoaiSPModel
    {
        public int LoaiId { get; set; }

        [Required]
        [MaxLength(50)]
        public string LoaiName { get; set; } = string.Empty;
    }
}
