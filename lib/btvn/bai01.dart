import 'package:flutter/material.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListViewDemo(),
    );
  }
}
class ListViewDemo extends StatelessWidget {
  const ListViewDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        leading: const Icon(Icons.home, color: Colors.black),
        title: const Text('ListView Demo', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Section 1: Chọn loại đề tài
          _buildHeader("Chọn loại đề tài"),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                _buildCircleItem("Đồ án"),
                _buildCircleItem("KLKS"),
                _buildCircleItem("Luận văn"),
                _buildCircleItem("Khác"),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Section 2: Chọn chuyên ngành
          _buildHeader("Chọn chuyên ngành thực hiện"),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: [
                _buildSpecialtyItem(
                    "Công nghệ phần mềm",
                    "Phát triển các ứng dụng giải quyết các vấn đề thực tế"
                ),
                _buildSpecialtyItem(
                    "Hệ thống thông tin",
                    "Phát triển các kỹ thuật xử lý thông tin trong tổ chức"
                ),
                _buildSpecialtyItem(
                    "Mạng máy tính",
                    "Xử lý các vấn đề liên quan đến mạng máy tính"
                ),
                _buildSpecialtyItem(
                    "An toàn thông tin",
                    "Thiết kế và đảm bảo an toàn cho hệ thống máy tính"
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget cho Tiêu đề Header màu xanh
  Widget _buildHeader(String title) {
    return Container(
      width: double.infinity,
      color: Colors.blue,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }

  // Widget cho các hình tròn màu tím
  Widget _buildCircleItem(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 90,
      height: 90,
      decoration: const BoxDecoration(
        color: Colors.deepPurple,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Widget cho mỗi dòng chuyên ngành (Item ListView)
  Widget _buildSpecialtyItem(String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFD3CFC4), // Màu xám beige như trong hình
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade600),
      ),
      child: Row(
        children: [
          const Icon(Icons.home, color: Color(0xFF424242), size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54, fontSize: 14),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward, color: Colors.black54),
        ],
      ),
    );
  }
}