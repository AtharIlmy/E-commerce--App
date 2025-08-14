// home_page.dart

import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

// Import local files, pastikan path-nya benar
import 'package:flutter_application_3/product_detail_page.dart';
import 'package:flutter_application_3/cart_page.dart';
import 'package:flutter_application_3/profile_page.dart';
import 'package:flutter_application_3/chat_list_page.dart';
import 'package:flutter_application_3/widgets/category_card.dart';
import 'package:flutter_application_3/widgets/product_card.dart';
import 'package:flutter_application_3/widgets/best_seller_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  int halamanAktif = 0;

  final List<Map<String, dynamic>> categories = [
    {'name': 'Bags', 'icon': Icons.shopping_bag_outlined, 'image': 'assets/images/bag-removebg-preview.png', 'color': Colors.grey.shade900},
    {'name': 'Clothing', 'icon': Icons.checkroom_outlined, 'image': 'assets/images/clothes-removebg-preview.png', 'color': Colors.grey.shade900},
    {'name': 'Shoes', 'icon': Icons.checkroom_outlined, 'image': 'assets/images/legacy-removebg-preview.png', 'color': Colors.grey.shade900},
    {'name': 'Lifestyle', 'icon': Icons.star_border, 'image': 'assets/images/nike.png', 'color': Colors.grey.shade900},
    {'name': 'More', 'icon': Icons.more_horiz, 'image': 'assets/images/arrow-removebg-preview.png', 'color': Colors.grey.shade900},
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Nike Air Force 1 Low',
      'categories': 'Mens Shoes',
      'price': '\$106.47',
      'image': 'assets/images/nike_air_force.png',
      'rating': '4.5',
      'isFavorite': false,
    },
    {
      'name': 'Nike Alphafly 3',
      'price': '\$251.81',
      'categories': 'Mens Road Racing Shoes',
      'image': 'assets/images/alphafly.png',
      'rating': '5.0',
      'isFavorite': false,
    },
    {
      'name': 'A''One EP',
      'categories': 'Basket Shoes',
      'price': '\$83.97',
      'image': 'assets/images/basket_shoes.png',
      'rating': '4.5',
      'isFavorite': false,
    },
    {
      'name': 'Nike Vomero Plus',
      'price': '\$69.97',
      'categories': 'Women''s Road Running Shoes',
      'image': 'assets/images/running_shoes.png',
      'rating': '4.5',
      'isFavorite': false,
    },
  ];

  final List<Map<String, dynamic>> bestSellers = [
    {
      'name': 'Nike Elite Pro Backpack',
      'categories': 'Bag women',
      'price': '\$10,107',
      'image': 'assets/images/bagwomen.png',
      'rating': '5.0',
      'discount': '15% OFF',
      'isFavorite': false,
    },
    {
      'name': 'Nike Windbreaker',
      'categories': 'Man',
      'price': '\$10,107',
      'image': 'assets/images/jaket.png',
      'rating': '5.0',
      'discount': '15% OFF',
      'isFavorite': false,
    },
  ];

  Widget getHomePage() {
    
    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          _buildHeader(),
          const SizedBox(height: 16),
          // Search Bar
          _buildSearchBar(),
          const SizedBox(height: 24),
          // Categories Section
          _buildCategoriesSection(),
          const SizedBox(height: 24),
          // Top Selling Section
          _buildTopSellingSection(),
          const SizedBox(height: 24),
          // Best Sellers Section
          _buildBestSellersSection(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20,
                  backgroundImage: AssetImage('assets/images/nike.png'),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Nike',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // Ubah warna teks
                      ),
                    ),
                    Text(
                      'Bekasi, Indonesia',
                      style: TextStyle(fontSize: 12, color: Colors.white70), // Ubah warna teks
                    ),
                  ],
                ),
              ],
            ),
          ),
          badges.Badge(
            badgeContent: const Text(
              '1',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            position: badges.BadgePosition.topEnd(top: -4, end: -4),
            child: IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.white), // Ubah warna ikon
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CartPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.grey.shade900, // Ubah warna container
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: const [
            Icon(Icons.search, color: Colors.white70), // Ubah warna ikon
            SizedBox(width: 8),
            Expanded(
              child: TextField(
                style: TextStyle(color: Colors.white), // Ubah warna teks input
                decoration: InputDecoration(
                  hintText: 'Search here...',
                  hintStyle: TextStyle(color: Colors.white54), // Ubah warna hint text
                  border: InputBorder.none,
                ),
              ),
            ),
            Icon(Icons.filter_list, color: Colors.white), // Ubah warna ikon
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), // Ubah warna teks
              ),
              Text(
                "See all",
                style: TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (_, index) {
              final category = categories[index];
              return CategoryCard(
                name: category['name'],
                icon: category['icon'],
                image: category['image'],
                color: category['color'], // Sudah diubah di list categories
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTopSellingSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Top Selling",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), // Ubah warna teks
              ),
              Text(
                "See all",
                style: TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (_, index) {
              final product = products[index];
              return ProductCard(
                name: product['name'],
                category: product['categories'],
                price: product['price'],
                image: product['image'],
                rating: double.parse(product['rating']),
                isFavorite: product['isFavorite'],
                onFavoriteToggle: () {
                  setState(() {
                    products[index]['isFavorite'] = !products[index]['isFavorite'];
                  });
                },
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(product: product),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBestSellersSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Best Sellers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), // Ubah warna teks
              ),
              Text(
                "See all",
                style: TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: bestSellers.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (_, index) {
            final product = bestSellers[index];
            return BestSellerCard(
              name: product['name'],
              category: product['categories'],
              price: product['price'],
              image: product['image'],
              rating: double.parse(product['rating']),
              discount: product['discount'],
              isFavorite: product['isFavorite'],
              onFavoriteToggle: () {
                setState(() {
                  bestSellers[index]['isFavorite'] = !bestSellers[index]['isFavorite'];
                });
              },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(product: product),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget getHalaman() {
    switch (halamanAktif) {
      case 1:
        return const CartPage();
      case 2:
        return const ChatListPage();
      case 3:
        return const ProfilePage();
      default:
        return getHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Ubah warna latar belakang body menjadi hitam
      body: getHalaman(),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.black, // Ubah warna tombol yang aktif
        color: Colors.grey.shade900, // Ubah warna navbar
        height: 60,
        index: halamanAktif,
        items: const <Widget>[
          Icon(Icons.home, size: 26, color: Colors.white),
          Icon(Icons.shopping_cart, size: 26, color: Colors.white),
          Icon(Icons.chat_bubble_outline, size: 26, color: Colors.white),
          Icon(Icons.person_outline, size: 26, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            halamanAktif = index;
          });
        },
      ),
    );
  }
}

// category_card.dart
class CategoryCard extends StatelessWidget {
  final String name;
  final IconData? icon;
  final String? image;
  final Color color;

  const CategoryCard({
    super.key,
    required this.name,
    this.icon,
    this.image,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (image != null)
            Image.asset(image!, height: 50)
          else if (icon != null)
            Icon(icon, size: 50, color: Colors.white) // Ubah warna ikon
          else
            const SizedBox(height: 50),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white), // Ubah warna teks
          ),
        ],
      ),
    );
  }
}

// product_card.dart
class ProductCard extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final String image;
  final double rating;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.rating,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade900, // Ubah warna container
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(25),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: Image.asset(image, height: 100),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: onFavoriteToggle,
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category,
              style: const TextStyle(color: Colors.blue, fontSize: 10),
            ),
            const SizedBox(height: 2),
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white), // Ubah warna teks
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold), // Ubah warna teks
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(rating.toString(), style: const TextStyle(color: Colors.white)), // Ubah warna teks
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// best_seller_card.dart
class BestSellerCard extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final String image;
  final double rating;
  final String discount;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const BestSellerCard({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.rating,
    required this.discount,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade900, // Ubah warna container
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(25),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(image, width: 100),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white), // Ubah warna teks
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category,
                    style: const TextStyle(color: Colors.white70, fontSize: 12), // Ubah warna teks
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      RatingBarIndicator(
                        rating: rating,
                        itemBuilder: (context, index) => const Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        itemCount: 5,
                        itemSize: 16.0,
                        direction: Axis.horizontal,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toString(),
                        style: const TextStyle(fontSize: 12, color: Colors.white), // Ubah warna teks
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white), // Ubah warna teks
                      ),
                      const SizedBox(width: 8),
                      Text(
                        discount,
                        style: const TextStyle(color: Colors.green, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: onFavoriteToggle,
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.white70, // Ubah warna ikon
                  ),
                ),
                const SizedBox(height: 24),
                const Icon(Icons.arrow_forward, color: Colors.white), // Ubah warna ikon
              ],
            ),
          ],
        ),
      ),
    );
  }
}