import 'package:flutter/material.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GiftScreen(),
    );
  }
}
class GiftScreen extends StatelessWidget {
  const GiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Màu sắc chủ đạo từ ảnh
    const Color momoPink = Color(0xFFA50064);
    const Color momoLightPink = Color(0xFFFFEBF2);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // --- 1. AppBar tùy chỉnh ---
            SliverAppBar(
              backgroundColor: Colors.white,
              floating: true,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () {},
              ),
              titleSpacing: 0,
              title: const Text(
                "Quà của Vinh (7)",
                style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              actions: [
                IconButton(icon: const Icon(Icons.print_outlined, color: Colors.black54), onPressed: () {}),
                IconButton(icon: const Icon(Icons.cancel_outlined, color: Colors.black54), onPressed: () {}),
              ],
            ),

            // --- 2. Hàng nút lọc (Horizontal Filter Bar) ---
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      _buildFilterButton(Icons.tune, "", isFirst: true), // Icon lọc
                      _buildFilterButton(null, "Sắp xếp", hasDropdown: true),
                      _buildFilterButton(null, "Dịch vụ", hasDropdown: true),
                      _buildFilterButton(null, "Gần tôi"),
                      _buildFilterButton(null, "Yêu thích"),
                    ],
                  ),
                ),
              ),
            ),

            // --- 3. Hàng thông tin Xu & Thẻ Quà ---
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Ô bên trái: Xu
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.orange[200]!),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.monetization_on, color: Colors.orange[600], size: 28),
                            const SizedBox(width: 8),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Đang có", style: TextStyle(color: Colors.black54, fontSize: 13)),
                                Text("1.955 Xu", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              ],
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Ô bên phải: 4 thẻ quà
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3355CC), // Màu xanh đậm
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Row(
                          children: [
                            // Giả lập icon hộp quà
                            Icon(Icons.redeem, color: Colors.white, size: 28),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Bỏ túi ngay", style: TextStyle(color: Colors.white70, fontSize: 13)),
                                Text("4 thẻ quà", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              ],
                            ),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- 4. Danh sách quà tặng ---
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildGiftItem(
                      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJ6bWj3y1Z4F_pP_w8qW2qW4p_pP_w8qW2qW&s", // URL ảnh CGV (giả lập)
                      shopName: "CGV -",
                      description: "Đồng giá 79K khi mua vé CGV 2D trên M...",
                      expiry: "HSD: 28/02/2025",
                      actionText: "Dùng ngay"
                  ),
                  _buildGiftItem(
                      iconData: Icons.sim_card_outlined,
                      shopName: "Mua Sim chính chủ",
                      description: "Giảm 100K\nCho đơn từ 0đ", // Chữ Giảm 100K đậm hơn
                      expiry: "HSD: 28/02/2025",
                      actionText: "Dùng ngay",
                      isTitleBold: true
                  ),
                  _buildGiftItem(
                      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_pP_w8qW2qW4p_pP_w8qW2qW&s", // URL ảnh VIB (giả lập)
                      shopName: "Ngân hàng Quốc Tế VIB",
                      description: "Tặng 100k\nKhi mở thẻ VIB Online Plus 2in1 (*)",
                      expiry: "HSD: 31/03/2025",
                      tagText: "Quà hiện vật",
                      actionText: "Dùng ngay",
                      isTitleBold: true
                  ),
                  _buildGiftItem(
                      iconData: Icons.umbrella_outlined,
                      shopName: "Thanh toán Bảo hiểm",
                      description: "Hoàn 15K\nCho hóa đơn từ 3.000.000đ",
                      expiry: "Hết hạn sau 5 ngày",
                      isExpiryUrgent: true,
                      actionText: "Dùng ngay",
                      isTitleBold: true
                  ),
                  _buildGiftItem(
                      iconData: Icons.local_car_wash_outlined,
                      shopName: "Phí không dừng",
                      description: "Giảm 10K\nCho đơn từ 100K",
                      expiry: "HSD: 31/12/2025", // <--- THÊM DÒNG NÀY VÀO
                      tagText: "KM đa tầng",
                      isTagTop: true,
                      actionText: "Thu thập",
                      isTitleBold: true
                  ),
                  const SizedBox(height: 20), // Khoảng trống dưới cùng
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

// --- HÀM HELPER: Xây dựng Nút lọc ---
  Widget _buildFilterButton(IconData? icon, String text, {bool isFirst = false, bool hasDropdown = false}) {
    return Container(
      margin: EdgeInsets.only(right: 8, left: isFirst ? 5 : 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)), // Sửa tại đây
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, color: Colors.black54, size: 20),
          if (icon != null && text.isNotEmpty) const SizedBox(width: 5),
          if (text.isNotEmpty) Text(text, style: const TextStyle(color: Colors.black87, fontSize: 13)),
          if (hasDropdown) const SizedBox(width: 5),
          if (hasDropdown) const Icon(Icons.keyboard_arrow_down, color: Colors.black54, size: 18),
        ],
      ),
    );
  }

  // --- HÀM HELPER: Xây dựng Item Quà tặng ---
  Widget _buildGiftItem({
    String? imageUrl,
    IconData? iconData,
    required String shopName,
    required String description,
    required String expiry,
    String? tagText,
    bool isTagTop = false,
    bool isExpiryUrgent = false,
    required String actionText,
    bool isTitleBold = false,
  }) {
    const Color momoPink = Color(0xFFA50064);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          // Sửa withOpacity thành withValues tại đây
          BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1)
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
            ),
            child: imageUrl != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(imageUrl, fit: BoxFit.contain, errorBuilder: (c,e,s) => const Icon(Icons.broken_image, color: Colors.grey),),
            )
                : Icon(iconData, color: momoPink, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (tagText != null && isTagTop)
                  Container(
                    margin: const EdgeInsets.only(bottom: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(5)),
                    child: Text(tagText, style: const TextStyle(color: Colors.black54, fontSize: 10)),
                  ),
                Text(
                  shopName,
                  style: TextStyle(color: isTitleBold ? Colors.black87 : Colors.black54, fontSize: 13),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87, height: 1.2),
                ),
                const SizedBox(height: 3),
                Text(
                  expiry,
                  style: TextStyle(
                      color: isExpiryUrgent ? Colors.deepOrange : Colors.black54,
                      fontSize: 12,
                      fontWeight: isExpiryUrgent ? FontWeight.bold : FontWeight.normal
                  ),
                ),
                const SizedBox(height: 5),
                if (tagText != null && !isTagTop)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                    child: Text(tagText, style: const TextStyle(color: Colors.black54, fontSize: 11)),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(Icons.favorite_border, color: Colors.grey, size: 20),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: actionText == "Thu thập" ? Colors.white : const Color(0xFFFEF0F5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: actionText == "Thu thập" ? momoPink : Colors.transparent),
                ),
                child: Text(
                  actionText,
                  style: const TextStyle(color: momoPink, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}