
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
	final TextEditingController _controller = TextEditingController();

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

	// Hàm tìm kiếm loại SP theo mã loại
	Future<void> searchLoaiSP(String maLoai) async {
		if (maLoai.isEmpty) return;
		setState(() => isLoading = true);
		// Lưu ý: Đổi 10.0.2.2 thành localhost nếu dùng iOS Simulator
		final url = Uri.parse('http://10.0.2.2:5144/api/LoaiSP/$maLoai');
		try {
			final response = await http.get(url);
			if (response.statusCode == 200) {
				final data = jsonDecode(response.body);
				setState(() {
					loaiSPs = [LoaiSP.fromJson(data)];
					isLoading = false;
				});
			} else {
				setState(() {
					loaiSPs = [];
					isLoading = false;
				});
				showSnackBar("Không tìm thấy loại SP này!");
			}
		} catch (e) {
			setState(() => isLoading = false);
			showSnackBar("Lỗi kết nối: $e");
		}
	}

	void showSnackBar(String message) {
		ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
	}

	// Hàm xóa loại SP
	Future<void> deleteLoaiSP(String maLoai) async {
		final url = Uri.parse('http://10.0.2.2:5144/api/LoaiSP/$maLoai');
		try {
			final response = await http.delete(url);
			if (response.statusCode == 200) {
				showSnackBar("Xóa thành công!");
				fetchData(); // Tải lại dữ liệu
			} else {
				showSnackBar("Lỗi xóa: ${response.statusCode}");
			}
		} catch (e) {
			showSnackBar("Lỗi kết nối: $e");
		}
	}

	@override
	void dispose() {
		_controller.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: Text(widget.title)),
      
			body: Column(
        
				children: [
					Padding(
						padding: const EdgeInsets.all(16.0),
						child: Row(
							children: [
								// Phải có Expanded để TextField không chiếm vô hạn chiều ngang
								Expanded(
									child: TextField(
										controller: _controller,
										decoration: const InputDecoration(
											labelText: 'Nhập mã loại',
											border: OutlineInputBorder(),
											isDense: true, // Làm cho ô nhập gọn hơn để vừa hàng
										),
									),
								),
								const SizedBox(width: 10), // Khoảng cách giữa ô nhập và nút
								ElevatedButton(
									onPressed: isLoading ? null : () => searchLoaiSP(_controller.text),
									style: ElevatedButton.styleFrom(
										padding: const EdgeInsets.symmetric(
											vertical: 16,
											horizontal: 20,
										),
									),
									child: isLoading
										? const SizedBox(
												width: 20,
												height: 20,
												child: CircularProgressIndicator(strokeWidth: 2),
											)
										: const Icon(Icons.search),
								),
							],
						),
					),
					const Divider(height: 30),
					Padding(
						padding: const EdgeInsets.all(16.0),
						child: Row(
							mainAxisAlignment: MainAxisAlignment.spaceBetween,
							children: [
								ElevatedButton(
									onPressed: isLoading ? null : fetchData,
									child: isLoading
											? const SizedBox(
													width: 20,
													height: 20,
													child: CircularProgressIndicator(strokeWidth: 2),
												)
											: const Text('Tải dữ liệu từ API'),
								),
								ElevatedButton.icon(
									onPressed: () {
										Navigator.push(
											context,
											MaterialPageRoute(builder: (context) => const AddLoaiSPPage()),
										);
									},
									icon: const Icon(Icons.add),
									label: const Text('Thêm loại sản phẩm'),
									style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
								),
							],
						),
					),
					Expanded(
						child: ListView.builder(
							itemCount: loaiSPs.length,
							itemBuilder: (context, index) {
								return ListTile(
									title: Text(loaiSPs[index].maLoai),
									subtitle: Text(loaiSPs[index].tenLoai),
									trailing: IconButton(
										icon: const Icon(Icons.delete, color: Colors.red),
										onPressed: () {
											// Gọi hàm xóa khi người dùng bấm nút
											deleteLoaiSP(loaiSPs[index].maLoai);
										},
									),
								);
							},
						),
					),
				],
			),
		);
	}
}

class AddLoaiSPPage extends StatefulWidget {
	const AddLoaiSPPage({super.key});

	@override
	State<AddLoaiSPPage> createState() => _AddLoaiSPPageState();
}

class _AddLoaiSPPageState extends State<AddLoaiSPPage> {
	// Các controller để lấy dữ liệu từ Form
	final TextEditingController _maLoaiController = TextEditingController();
	final TextEditingController _tenLoaiController = TextEditingController();
	bool _isSending = false;
  
	// Hàm thực hiện gửi dữ liệu lên API
	Future<void> saveLoaiSP() async {
		final maLoai = _maLoaiController.text.trim();
		final tenLoai = _tenLoaiController.text.trim();

		if (maLoai.isEmpty || tenLoai.isEmpty) {
			_showSnackBar("Vui lòng nhập đầy đủ thông tin!");
			return;
		}

		setState(() => _isSending = true);
		final url = Uri.parse('http://10.0.2.2:5144/api/LoaiSP');
		try {
			final response = await http.post(url,
				headers: {"Content-Type": "application/json"},
				body: jsonEncode({
					"LoaiId": int.tryParse(_maLoaiController.text.trim()) ?? 0,
					"LoaiName": _tenLoaiController.text.trim(),
				}),
			);

			if (response.statusCode == 201 || response.statusCode == 200) {
				_showSnackBar("Thêm thành công!");
				_maLoaiController.clear();
				_tenLoaiController.clear();
				// Quay lại màn hình trước sau 1.5 giây
				Future.delayed(const Duration(milliseconds: 1500), () {
					if (mounted) {
						Navigator.pop(context);
					}
				});
			} else {
				_showSnackBar("Lỗi từ server: ${response.statusCode}");
			}
		} catch (e) {
			_showSnackBar("Lỗi kết nối: $e");
		} finally {
			if (mounted) {
				setState(() => _isSending = false);
			}
		}
	}
  Future<void> updateLoaiSP(String maLoai, String tenMoi) async {
final url = Uri.parse('http://10.0.2.2:5144/api/LoaiSP/');
try {
final response = await http.put(url,
headers: {"Content-Type": "application/json"},
body: jsonEncode({
"loaiId": maLoai, // Khớp với Model của bạn
"loaiName": tenMoi,
}),
);
if (response.statusCode == 200) {
_showSnackBar("Cập nhật thành công!");
Navigator.pop(context); // Quay lại trang danh sách
} else {
_showSnackBar("Lỗi cập nhật!");
}
} catch (e) {
print("Lỗi: $e");
}
}
  

	void _showSnackBar(String message) {
		ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
	}

	@override
	void dispose() {
		_maLoaiController.dispose();
		_tenLoaiController.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Thêm Loại Sản Phẩm Mới')),
			body: Padding(
				padding: const EdgeInsets.all(20.0),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						const Text("Mã Loại SP:",
							style: TextStyle(fontWeight: FontWeight.bold),
						),
						const SizedBox(height: 8),
						TextField(
							controller: _maLoaiController,
							decoration: const InputDecoration(
								hintText: "Nhập mã (ví dụ: L05)",
								border: OutlineInputBorder(),
							),
						),
						const SizedBox(height: 20),
						const Text("Tên Loại SP:",
							style: TextStyle(fontWeight: FontWeight.bold),
						),
						const SizedBox(height: 8),
						TextField(
							controller: _tenLoaiController,
							decoration: const InputDecoration(
								hintText: "Nhập tên loại sản phẩm",
								border: OutlineInputBorder(),
							),
						),
						const SizedBox(height: 30),
						SizedBox(
							width: double.infinity,
							height: 50,
							child: ElevatedButton(
								onPressed: _isSending ? null : saveLoaiSP,
								style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
								child: _isSending
									? const CircularProgressIndicator(color: Colors.white)
									: const Text("LƯU VÀO DATABASE",
										style: TextStyle(color: Colors.white),
									),
							),
						),
					],
				),
			),
		);
	}
}