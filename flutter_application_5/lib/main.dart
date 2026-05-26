import 'package:flutter/material.dart';
import 'screens/danh_sach_dien_thoai.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quản lý Điện thoại',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF5B9BD5),
        useMaterial3: true,
      ),
      home: const DanhSachDienThoai(),
    );
  }
}
