
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoaiSP {
	final String maLoai;
	final String tenLoai;

	LoaiSP({required this.maLoai, required this.tenLoai});

	factory LoaiSP.fromJson(Map<String, dynamic> json) => LoaiSP(
				maLoai: json['maLoai']?.toString() ?? '',
				tenLoai: json['tenLoai']?.toString() ?? '',
			);
}

class LoadLoaiSP extends StatefulWidget {
	const LoadLoaiSP({super.key, required this.title});
	final String title;

	@override
	State<LoadLoaiSP> createState() => _LoadLoaiSPState();
}

class _LoadLoaiSPState extends State<LoadLoaiSP> {
	List<LoaiSP> loaiSPs = [];
	bool isLoading = false;
	static const String baseUrl = 'http://10.0.2.2:5144/api/LoaiSP';

	// Hàm gọi API
	Future<void> fetchData() async {
		setState(() {
			isLoading = true;
		});
		try {
			// Lưu ý: Nếu chạy trên Emulator Android, sử dụng 10.0.2.2
			final response = await http.get(Uri.parse(baseUrl));
			// Lấy dữ liệu thành công
			if (response.statusCode == 200) {
				setState(() {
					loaiSPs = (jsonDecode(response.body) as List)
							.map((e) => LoaiSP.fromJson(e))
							.toList();
					isLoading = false;
				});
			} else {
				throw Exception('Lỗi tải dữ liệu: ${response.body} ');
			}
		} catch (e) {
			setState(() {
				isLoading = false;
			});
			// Hiển thị thông báo lỗi nếu không kết nối được
			ScaffoldMessenger.of(context)
					.showSnackBar(const SnackBar(content: Text('Không thể kết nối API')));
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: Text(widget.title)),
			body: Column(
				children: [
					Padding(
						padding: const EdgeInsets.all(16.0),
						child: ElevatedButton(
							onPressed: isLoading ? null : fetchData,
							child: isLoading
									? const SizedBox(
											width: 20,
											height: 20,
											child: CircularProgressIndicator(strokeWidth: 2),
										)
									: const Text('Tải dữ liệu từ API'),
						),
					),
					Expanded(
						child: ListView.builder(
							itemCount: loaiSPs.length,
							itemBuilder: (context, index) {
								return ListTile(
									title: Text(loaiSPs[index].maLoai),
									subtitle: Text(loaiSPs[index].tenLoai),
								);
							},
						),
					),
				],
			),
		);
	}
}