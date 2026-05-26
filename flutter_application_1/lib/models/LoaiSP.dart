class LoaiSP {
String maLoai;
String tenLoai;
LoaiSP({required this.maLoai, required this.tenLoai});
factory LoaiSP.fromJson(Map<String, dynamic> json) {
return LoaiSP(
maLoai: json['maLoai'],
tenLoai: json['tenLoai']);
}
}