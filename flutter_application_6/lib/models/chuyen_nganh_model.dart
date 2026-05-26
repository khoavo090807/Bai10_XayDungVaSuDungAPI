class ChuyenNganh {
  final int maCN;
  final String tenCN;
  final String? moTa;

  ChuyenNganh({required this.maCN, required this.tenCN, this.moTa});

  factory ChuyenNganh.fromJson(Map<String, dynamic> json) {
    return ChuyenNganh(
      maCN: json['maCN'],
      tenCN: json['tenCN'],
      moTa: json['moTa'],
    );
  }
}
