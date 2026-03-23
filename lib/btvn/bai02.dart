import 'package:flutter/material.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MoMoHomeScreen(),
    );
  }
}
class MoMoHomeScreen extends StatelessWidget {
  const MoMoHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Màu hồng chủ đạo của MoMo
    const Color momoPink = Color(0xFFA50064);

    return Scaffold(
      backgroundColor: Colors.grey[100], // Màu nền hơi xám nhẹ
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // --- AppBar tùy chỉnh ---
            const SliverAppBar(
              backgroundColor: Colors.white,
              floating: true,
              pinned: false,
              elevation: 0,
              title: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey, size: 28),
                  SizedBox(width: 10),
                  Text("Tìm kiếm", style: TextStyle(color: Colors.grey)),
                  Spacer(),
                  Icon(Icons.qr_code_scanner, color: momoPink, size: 28),
                ],
              ),
            ),

            // --- Lưới 12 Dịch vụ chính ---
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 cột
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.85, // Tỷ lệ chiều rộng/cao của item
                ),
                delegate: SliverChildListDelegate([
                  _buildGridItem(Icons.send, "Chuyển tiền", Colors.redAccent),
                  _buildGridItem(Icons.receipt_long, "Thanh toán\nhóa đơn", Colors.teal),
                  _buildGridItem(Icons.phone_android, "Nạp tiền\nđiện thoại", Colors.blue),
                  _buildGridItem(Icons.card_giftcard, "Mua mã thẻ di\nđộng", Colors.orange),
                  _buildGridItem(Icons.savings, "Heo Đất MoMo", Colors.pink[300]!),
                  _buildGridItem(Icons.directions_walk, "Đi bộ cùng\nMoMo", Colors.green),
                  _buildGridItem(Icons.water_drop, "Thanh toán\nnước", Colors.blue[300]!),
                  _buildGridItem(Icons.account_balance_wallet, "Quản lý chi\ntiêu", Colors.teal[300]!),
                  _buildGridItem(Icons.group, "Quỹ nhóm", Colors.purple),
                  _buildGridItem(Icons.auto_graph, "Chứng Khoán", Colors.blueAccent),
                  _buildGridItem(Icons.sms, "Vietlott SMS", Colors.red),
                  _buildGridItem(Icons.more_horiz, "Xem thêm\ndịch vụ", Colors.grey[600]!),
                ]),
              ),
            ),

            // --- Tiêu đề "Sự kiện đang diễn ra" ---
            _buildSectionHeader("Sự kiện đang diễn ra"),

            // --- Banner Quảng cáo Tết ---
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color(0xFFFFD180), // Màu nền vàng nhạt
                    boxShadow: [
                      BoxShadow(color: Colors.grey.withValues(alpha: 0.3), spreadRadius: 1, blurRadius: 5),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  // Phần này phức tạp, ta dùng ảnh hoặc Stack
                  child: Stack(
                    children: [
                      // Giả lập ảnh nền Lắc Xì
                      Positioned.fill(
                        child: Container(color: const Color(0xFFFEE7B1)),
                      ),
                      // Chữ LẮC XÌ góc trên trái
                      Positioned(
                        top: 10, left: 10,
                        child: Text("LẮC XÌ", style: TextStyle(color: Colors.pink[800], fontWeight: FontWeight.bold, fontSize: 18)),
                      ),
                      // Text chính
                      const Positioned(
                        top: 40, left: 20, right: 20,
                        child: Column(
                          children: [
                            Text("Tích Lá Lộc càng nhiều", style: TextStyle(fontSize: 16, color: Colors.black87)),
                            Text("Thưởng cuối càng lớn", style: TextStyle(fontSize: 16, color: Colors.black87)),
                            Text("Đến 50 triệu", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.red)),
                          ],
                        ),
                      ),
                      // Nút "CHƠI NGAY"
                      Positioned(
                        bottom: 15, left: 0, right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                            decoration: BoxDecoration(
                              color: momoPink,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text("CHƠI NGAY", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // --- Tiêu đề "MoMo đề xuất" ---
            _buildSectionHeader("MoMo đề xuất"),

            // --- Hàng Dịch vụ Đề xuất (Ngang) ---
            SliverToBoxAdapter(
              child: SizedBox(
                height: 110,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      _buildSuggestedItem(Icons.money, "Vay Nhanh", Colors.deepOrange),
                      _buildSuggestedItem(Icons.movie, "Mua vé xem...", Colors.orangeAccent),
                      _buildSuggestedItem(Icons.card_travel, "Túi Thần Tài", Colors.redAccent),
                      _buildSuggestedItem(Icons.receipt, "Ví Trả Sau", Colors.blue[400]!),
                      _buildSuggestedItem(Icons.savings, "Gửi Tiết Kiệm", Colors.green),
                    ],
                  ),
                ),
              ),
            ),

            // --- Dấu 3 chấm (Pager indicator giả lập) ---
            SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.pinkAccent)),
                      const SizedBox(width: 5),
                      Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[300])),
                      const SizedBox(width: 5),
                      Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[300])),
                    ],
                  ),
                ),
              ),
            ),

            // --- Banner "Gieo quẻ" cuối ---
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEFDF3), // Màu nền kem nhạt
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.orange[200]!),
                  ),
                  child: Row(
                    children: [
                      // Icon quà tặng
                      Container(
                        width: 45, height: 45,
                        decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.redeem, color: Colors.red, size: 30),
                      ),
                      const SizedBox(width: 15),
                      // Text
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("2025 nhờ ai mà nở hoa?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                            SizedBox(height: 3),
                            Text("Gieo quẻ với AI, tìm quý nhân của bạn", style: TextStyle(fontSize: 13, color: Colors.black54)),
                          ],
                        ),
                      ),
                      // Nút "Gieo ngay"
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.red[50]!,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.redAccent),
                        ),
                        child: const Text("Gieo ngay", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // --- Tiêu đề "Có thể bạn quan tâm" (Giả lập) ---
            _buildSectionHeader("Có thể bạn quan tâm"),

            // --- Các item tin tức giả lập phía dưới ---
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 30), // Thêm padding dưới cùng để không bị che bởi BottomBar
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                      child: const Center(child: Text("Item tin tức")),
                    ),
                  ),
                  childCount: 5,
                ),
              ),
            ),

          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: momoPink,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: 0, // Chọn item đầu tiên "MoMo"
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "MoMo"),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Ưu đãi"),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner, color: Colors.white, size: 35,),
            label: "Quét mọi QR",
            activeIcon: Padding(
              padding: EdgeInsets.only(bottom: 2),
              child: Icon(Icons.qr_code_scanner_outlined, color: Colors.white, size: 35),
            ),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Lịch sử GD"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Tôi"),
        ],
      ),
      // Giả lập nút "Quét mọi QR" nổi lên
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        backgroundColor: momoPink,
        elevation: 1,
        child: const Icon(Icons.qr_code_scanner, size: 35, color: Colors.white,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // --- HÀM HELPER: Xây dựng Item cho Lưới chính ---
  Widget _buildGridItem(IconData iconData, String title, Color iconColor) {
    return Column(
      children: [
        Container(
          width: 55, height: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(color: Colors.grey.withValues(alpha: 0.1), spreadRadius: 1, blurRadius: 2),
            ],
          ),
          child: Icon(iconData, color: iconColor, size: 32),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11.5, color: Colors.black87),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  // --- HÀM HELPER: Xây dựng Item Đề xuất (Ngang) ---
  Widget _buildSuggestedItem(IconData iconData, String title, Color iconColor) {
    return Container(
      width: 100,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // --- HÀM HELPER: Xây dựng Tiêu đề các phần ---
  Widget _buildSectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(left: 15, top: 20, bottom: 8),
        child: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }
}