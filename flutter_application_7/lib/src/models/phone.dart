class Phone {
  final int id;
  final String name;
  final num price;
  final String? imageUrl;
  final String? description;

  const Phone({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.description,
  });

  factory Phone.fromJson(Map<String, dynamic> json) {
    return Phone(
      id: (json['maDt'] ?? json['MaDt'] ?? json['id']) as int,
      name: (json['tenDt'] ?? json['TenDt'] ?? json['name'] ?? '') as String,
      price: (json['gia'] ?? json['Gia'] ?? json['price'] ?? 0) as num,
      imageUrl: (json['anh'] ?? json['Anh'] ?? json['imageUrl']) as String?,
      description: (json['moTa'] ?? json['MoTa'] ?? json['description'])
          as String?,
    );
  }
}

