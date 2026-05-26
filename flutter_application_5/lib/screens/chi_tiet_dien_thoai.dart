import 'package:flutter/material.dart';
import '../models/dien_thoai.dart';

/// Màn hình chi tiết thông tin sản phẩm điện thoại
class ChiTietDienThoai extends StatelessWidget {
  final DienThoai dienThoai;

  const ChiTietDienThoai({super.key, required this.dienThoai});

  /// Format giá tiền VND
  String formatGia(int gia) {
    String giaStr = gia.toString();
    String result = '';
    int count = 0;
    for (int i = giaStr.length - 1; i >= 0; i--) {
      count++;
      result = giaStr[i] + result;
      if (count % 3 == 0 && i != 0) {
        result = '.$result';
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'THÔNG TIN SẢN PHẨM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF5B9BD5),
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tên điện thoại
              Text(
                'Tên: ${dienThoai.tenDT}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Ảnh sản phẩm - hiển thị lớn, chính giữa
              Center(
                child: dienThoai.anh != null && dienThoai.anh!.isNotEmpty
                    ? Image.network(
                        dienThoai.anh!,
                        height: 280,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 280,
                            width: double.infinity,
                            color: Colors.grey[200],
                            child: const Icon(
                              Icons.phone_android,
                              size: 80,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                    : Container(
                        height: 280,
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: const Icon(
                          Icons.phone_android,
                          size: 80,
                          color: Colors.grey,
                        ),
                      ),
              ),
              const SizedBox(height: 20),

              // Giá sản phẩm
              Text(
                'Giá: ${formatGia(dienThoai.gia)} đ',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 16),

              // Mô tả
              const Text(
                'Mô tả',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                dienThoai.moTa ?? 'Hàng chính hãng',
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),

      // Nút quay lại ở góc dưới phải
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF5B9BD5),
        onPressed: () => Navigator.pop(context),
        child: const Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }
}
