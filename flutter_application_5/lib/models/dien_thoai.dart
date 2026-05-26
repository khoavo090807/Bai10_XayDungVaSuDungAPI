/// Model ánh xạ từ bảng tblDienThoai trong CSDL
class DienThoai {
  final int maDT;
  final String tenDT;
  final int gia;
  final String? anh;
  final String? moTa;

  DienThoai({
    required this.maDT,
    required this.tenDT,
    required this.gia,
    this.anh,
    this.moTa,
  });

  /// Chuyển từ JSON (API response) sang DienThoai
  factory DienThoai.fromJson(Map<String, dynamic> json) {
    return DienThoai(
      maDT: json['maDt'] as int,
      tenDT: json['tenDt']?.toString() ?? '',
      gia: json['gia'] as int,
      anh: json['anh'] as String?,
      moTa: json['moTa'] as String?,
    );
  }
}
