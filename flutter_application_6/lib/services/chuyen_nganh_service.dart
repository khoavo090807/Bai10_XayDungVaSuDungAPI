import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/chuyen_nganh_model.dart';

class ChuyenNganhService {
  // 10.0.2.2 = localhost máy host khi chạy Android emulator
  // Port 5144 = http profile trong TaoAPI/Properties/launchSettings.json
  // Thiết bị thật: đổi thành IP LAN, vd: http://192.168.1.x:5144/api/ChuyenNganh
  static const String baseUrl = 'http://10.0.2.2:5144/api/ChuyenNganh';

  static Future<List<ChuyenNganh>> getAll() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => ChuyenNganh.fromJson(e)).toList();
    }
    throw Exception('Lỗi server: ${response.statusCode}');
  }
}
