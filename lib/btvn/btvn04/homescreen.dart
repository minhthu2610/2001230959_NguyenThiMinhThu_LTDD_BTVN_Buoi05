import 'package:flutter/material.dart';
import 'package:nguyenthiminhthu_2001230959_ltdd_buoi5_bai1/btvn/btvn04/product_model.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroScreen(),
    );
  }
}
// --- MÀN HÌNH 01: GIỚI THIỆU ---
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://huit.edu.vn/menu/logo-huit.png', height: 150), // Thay bằng link ảnh logo HUIT
            const SizedBox(height: 30),
            const Text("Cửa hàng điện thoại",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("140 Lê Trọng Tấn, Tân Phú, TP.Hồ Chí Minh",
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ShopScreen()));
              },
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(), padding: const EdgeInsets.all(15),
                backgroundColor: Colors.white, foregroundColor: Colors.black,
              ),
              child: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MÀN HÌNH 02: CỬA HÀNG (SHOP) ---
class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final List<Product> products = [
    Product(name: "Điện thoại 01", description: "điện thoại mới của hãng Samsung với công nghệ hiện đại", price: 1200.0, imageUrl: "https://vcdn-sohoa.vnecdn.net/2023/02/02/s23-ultra-finish-1675294523-2615-1675294612.jpg"),
    Product(name: "Điện thoại 02", description: "điện thoại mẫu mã mới nhất 2024", price: 200.0, imageUrl: "https://cdn.tgdd.vn/Products/Images/42/305658/samsung-galaxy-a05s-bac-thumb-600x600.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text("Cửa hàng điện thoại"),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart))],
      ),
      // --- THIẾT KẾ DRAWER ---
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFEEEEEE)),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: NetworkImage('https://huit.edu.vn/menu/logo-huit.png'),
              ),
              accountName: const Text("Vũ Văn Vinh", style: TextStyle(color: Colors.black)),
              accountEmail: const Text("vinhvv@huit.edu.vn", style: TextStyle(color: Colors.black54)),
            ),
            Expanded(
              child: Container(
                color: Colors.blue, // Màu xanh như trong hình
                child: Column(
                  children: [
                    _buildDrawerItem(Icons.business_center, "Cửa hàng", () => Navigator.pop(context)),
                    _buildDrawerItem(Icons.shopping_cart, "Giỏ hàng", () {}),
                    _buildDrawerItem(Icons.logout, "Thoát", () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const IntroScreen()), (route) => false)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(15),
              child: Text("Chọn sản phẩm bạn muốn sử dụng", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            // --- DANH SÁCH SẢN PHẨM CUỘN NGANG ---
            SizedBox(
              height: 420,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return _buildProductCard(products[index]);
                },
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text("Sản phẩm được lựa chọn nhiều nhất", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET CON: CARD SẢN PHẨM ---
  Widget _buildProductCard(Product product) {
    return Container(
      width: 280,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(product.imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover),
          ),
          const SizedBox(height: 15),
          Text(product.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(product.description, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("${product.price}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Container(
                decoration: BoxDecoration(color: Colors.tealAccent[700], borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              )
            ],
          )
        ],
      ),
    );
  }

  // --- WIDGET CON: ITEM TRONG DRAWER ---
  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }
}