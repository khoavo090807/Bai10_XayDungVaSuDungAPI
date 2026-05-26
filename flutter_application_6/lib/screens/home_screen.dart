import 'package:flutter/material.dart';
import '../models/chuyen_nganh_model.dart';
import '../services/chuyen_nganh_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ---- Dữ liệu tĩnh "Chọn loại đề tài" ----
  final List<Map<String, dynamic>> _loaiDeTai = [
    {'ten': 'Đồ án',   'color': const Color(0xFFE53935)},
    {'ten': 'KLKS',    'color': const Color(0xFF8E24AA)},
    {'ten': 'Luận văn','color': const Color(0xFF1E88E5)},
    {'ten': 'Khác',    'color': const Color(0xFF6A1B9A)},
  ];

  String? _selectedLoaiDeTai;

  // ---- Dữ liệu API "Chọn chuyên ngành thực hiện" ----
  List<ChuyenNganh> _chuyenNganhList = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchChuyenNganh();
  }

  Future<void> _fetchChuyenNganh() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final data = await ChuyenNganhService.getAll();
      setState(() {
        _chuyenNganhList = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC107),
        leading: const Icon(Icons.home, color: Colors.black),
        title: const Text(
          'ListViewDemo',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header "Chọn loại đề tài" ──
          _buildSectionHeader('Chọn loại đề tài'),

          // ── Row nút tròn ──
          Container(
            color: const Color(0xFF42A5F5),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _loaiDeTai.map((loai) {
                final bool selected = _selectedLoaiDeTai == loai['ten'];
                return GestureDetector(
                  onTap: () => setState(
                      () => _selectedLoaiDeTai = loai['ten'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: loai['color'] as Color,
                      border: selected
                          ? Border.all(color: Colors.white, width: 3)
                          : null,
                      boxShadow: selected
                          ? [
                              const BoxShadow(
                                  color: Colors.black38,
                                  blurRadius: 8,
                                  spreadRadius: 1)
                            ]
                          : [],
                    ),
                    child: Center(
                      child: Text(
                        loai['ten'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // ── Header "Chọn chuyên ngành thực hiện" ──
          _buildSectionHeader('Chọn chuyên ngành thực hiện'),

          // ── ListView chuyên ngành từ API ──
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? _buildErrorView()
                    : RefreshIndicator(
                        onRefresh: _fetchChuyenNganh,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(top: 4, bottom: 8),
                          itemCount: _chuyenNganhList.length,
                          itemBuilder: (context, index) =>
                              _buildChuyenNganhCard(_chuyenNganhList[index]),
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  // ── Widget header section xanh ──
  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF1976D2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }

  // ── Card từng chuyên ngành ──
  Widget _buildChuyenNganhCard(ChuyenNganh item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 1.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Đã chọn: ${item.tenCN}'),
            duration: const Duration(seconds: 1),
          ));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Row(
            children: [
              const Icon(Icons.home, color: Colors.grey, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.tenCN,
                      style: const TextStyle(
                        color: Color(0xFFD32F2F),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    if (item.moTa != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        item.moTa!,
                        style: TextStyle(
                            color: Colors.grey[700], fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward, color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ── Màn hình lỗi kết nối ──
  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 56, color: Colors.grey),
            const SizedBox(height: 12),
            const Text(
              'Không kết nối được API',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              'Hãy đảm bảo TaoAPI đang chạy\nvà đã chạy SQL tạo bảng tblChuyenNganh',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _fetchChuyenNganh,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
            ),
          ],
        ),
      ),
    );
  }
}
