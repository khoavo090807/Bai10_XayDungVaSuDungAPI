import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/dien_thoai.dart';
import 'chi_tiet_dien_thoai.dart';

/// Màn hình danh mục sản phẩm - hiển thị danh sách điện thoại
class DanhSachDienThoai extends StatefulWidget {
  const DanhSachDienThoai({super.key});

  @override
  State<DanhSachDienThoai> createState() => _DanhSachDienThoaiState();
}

class _DanhSachDienThoaiState extends State<DanhSachDienThoai> {
  List<DienThoai> danhSach = [];
  bool isLoading = false;
  String? errorMessage;

  // Địa chỉ API - dùng 10.0.2.2 cho Android Emulator
  static const String baseUrl = 'http://10.0.2.2:5144/api/DienThoai';

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  /// Gọi API lấy danh sách điện thoại
  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        setState(() {
          danhSach = (jsonDecode(response.body) as List)
              .map((e) => DienThoai.fromJson(e))
              .toList();
          isLoading = false;
        });
      } else {
        throw Exception('Lỗi tải dữ liệu: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Không thể kết nối API: $e';
      });
    }
  }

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
          'DANH MỤC SẢN PHẨM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF5B9BD5),
        elevation: 2,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // Đang tải
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Đang tải dữ liệu...'),
          ],
        ),
      );
    }

    // Lỗi kết nối
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: fetchData,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
            ),
          ],
        ),
      );
    }

    // Danh sách rỗng
    if (danhSach.isEmpty) {
      return const Center(
        child: Text('Không có dữ liệu điện thoại'),
      );
    }

    // Danh sách điện thoại
    return RefreshIndicator(
      onRefresh: fetchData,
      child: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: danhSach.length,
        separatorBuilder: (context, index) => const SizedBox(height: 4),
        itemBuilder: (context, index) {
          final dt = danhSach[index];
          return _buildDienThoaiCard(dt);
        },
      ),
    );
  }

  /// Widget card hiển thị thông tin điện thoại trong danh sách
  Widget _buildDienThoaiCard(DienThoai dt) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          // Chuyển sang trang chi tiết
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChiTietDienThoai(dienThoai: dt),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ảnh sản phẩm
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: dt.anh != null && dt.anh!.isNotEmpty
                    ? Image.network(
                        dt.anh!,
                        width: 90,
                        height: 90,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 90,
                            height: 90,
                            color: Colors.grey[200],
                            child: const Icon(
                              Icons.phone_android,
                              size: 40,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                    : Container(
                        width: 90,
                        height: 90,
                        color: Colors.grey[200],
                        child: const Icon(
                          Icons.phone_android,
                          size: 40,
                          color: Colors.grey,
                        ),
                      ),
              ),
              const SizedBox(width: 12),

              // Thông tin sản phẩm
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tên điện thoại
                    Text(
                      dt.tenDT,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),

                    // Mô tả ngắn
                    Text(
                      dt.moTa ?? 'Hàng chính hãng',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    // Giá
                    Text(
                      'Giá: ${formatGia(dt.gia)} đ',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
