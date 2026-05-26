import 'package:flutter/material.dart';
import 'package:flutter_application_3/LoadLoaiSP.dart';
void main() {
  runApp(const TestAPIDemo());
}


class TestAPIDemo extends StatelessWidget {
const TestAPIDemo({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Flutter Demo',
theme: ThemeData(primarySwatch: Colors.blue),
home: LoadLoaiSP(title: 'Loại Sản Phẩm'),
);
}
}