import 'package:flutter/material.dart';
import 'package:p5/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data produk (nama, gambar, deskripsi)
    final List<Map<String, String>> products = [
      {
        "name": "Samsung Galaxy S24",
        "image": "assets/images/samsung.jpg",
        "description": "Smartphone flagship dengan prosesor Exynos terbaru dan layar AMOLED 6.8 inci."
      },
      {
        "name": "iPhone 15 Pro",
        "image": "assets/images/iphone.jpg",
        "description": "Performa cepat dengan chip A17 Bionic dan kamera ProRAW untuk hasil foto profesional."
      },
      {
        "name": "Xiaomi 14 Ultra",
        "image": "assets/images/xiaomi.jpg",
        "description": "Mengusung kamera Leica dengan hasil jernih dan baterai tahan lama 5000mAh."
      },
      {
        "name": "Oppo Find X7",
        "image": "assets/images/oppo.jpg",
        "description": "Desain elegan dan teknologi pengisian cepat SUPERVOOC generasi terbaru."
      },
      {
        "name": "Vivo V30",
        "image": "assets/images/vivo.jpg",
        "description": "Smartphone stylish dengan kamera depan 50MP dan fitur portrait yang menawan."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.asset(
                product["image"]!,
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(product["name"]!),
              subtitle: Text(
                product["description"]!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: product["name"]!,
                      imagePath: product["image"]!,
                      description: product["description"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}