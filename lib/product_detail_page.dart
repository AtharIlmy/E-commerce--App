// product_detail_page.dart (kode yang telah diperbarui)

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_application_3/models/product.dart';
import 'package:flutter_application_3/cart_page.dart';
import 'package:flutter_application_3/models/cart_item.dart';
import 'package:flutter_application_3/cart_data.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> with TickerProviderStateMixin {
  int _halamanAktifGambar = 0;
  int _ukuranYangDipilih = -1;
  late final PageController _pageController;
  late final TabController _tabController;

  List<String> _productImages = [];

  final List<String> _ukuranSepatuUS = ['5', '5.5', '6', '6.5', '7'];
  final List<String> _ukuranSepatuUK = ['4.5', '5', '5.5', '6', '6.5'];
  final List<String> _ukuranSepatuEU = ['38', '38.5', '39', '39.5', '40'];
  
  late List<String> _currentSizes;

  // Dummy data untuk ulasan produk
  final List<Map<String, dynamic>> _productReviews = [
    {
      'user_name': 'Royal Parvej',
      'user_image': 'assets/images/user1.png', // Ganti dengan path gambar pengguna Anda
      'rating': 5.0,
      'date': '10.02.2020',
      'review_text':
          'The most comfortable Nike\'s I\'ve wom in the past couple of years has been the 32s. These have surpassed that. They look amazing and have comfort. You can see where this review is going.',
    },
    {
      'user_name': 'Prosing Rox',
      'user_image': 'assets/images/user2.png', // Ganti dengan path gambar pengguna Anda
      'rating': 4.0,
      'date': '09.02.2020',
      'review_text':
          'I love a good looking shoe, but comfort is where it\'s at for me. I can\'t say how well they are for playing ball in, but for everyday wear they are amazing, I think they\'re more comfortable than my lebron 17s.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _productImages = [
      widget.product['image'],
      'assets/images/design1-removebg-preview.png',
      'assets/images/design_force-removebg-preview.png',
      'assets/images/design3-removebg-preview.png',
      'assets/images/design4.png',
    ];
    _pageController = PageController(initialPage: _halamanAktifGambar);
    _tabController = TabController(length: 3, vsync: this);
    _currentSizes = _ukuranSepatuUS;

    _tabController.addListener(() {
      setState(() {
        _ukuranYangDipilih = -1;
        if (_tabController.index == 0) {
          _currentSizes = _ukuranSepatuUS;
        } else if (_tabController.index == 1) {
          _currentSizes = _ukuranSepatuUK;
        } else {
          _currentSizes = _ukuranSepatuEU;
        }
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _addToCart() {
    if (_ukuranYangDipilih == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a size first.'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final newCartItem = CartItem(
      name: widget.product['name'] ?? 'Unknown Product',
      price: widget.product['price'] ?? '\$0.00',
      image: widget.product['image'] ?? '',
      size: _currentSizes[_ukuranYangDipilih],
      quantity: 1,
    );

    CartData.cartItems.add(newCartItem);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.product['name']} added to cart!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Widget untuk menampilkan satu ulasan
  Widget _buildReviewItem(Map<String, dynamic> review) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage(review['user_image']),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          review['user_name'],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        RatingBarIndicator(
                          rating: review['rating'],
                          itemBuilder: (context, index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          itemCount: 5,
                          itemSize: 16.0,
                          direction: Axis.horizontal,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      review['review_text'],
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      review['date'],
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Image.asset(
          'assets/images/nike.png', // Ganti dengan path logo Nike Anda
          height: 24,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 250,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: _productImages.length,
                    onPageChanged: (index) {
                      setState(() {
                        _halamanAktifGambar = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Image.asset(
                        _productImages[index],
                        fit: BoxFit.contain,
                      );
                    },
                  ),
                  Positioned(
                    bottom: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_productImages.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 4,
                          width: _halamanAktifGambar == index ? 24 : 8,
                          decoration: BoxDecoration(
                            color: _halamanAktifGambar == index ? Colors.black : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Men's Shoe",
                            style: const TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.product['name'] ?? '',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.orange, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                "(4.5)",
                                style: const TextStyle(color: Colors.black, fontSize: 14),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.product['price'] ?? '',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Size:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 40,
                    child: Row(
                      children: [
                        Expanded(
                          child: TabBar(
                            controller: _tabController,
                            isScrollable: true,
                            labelColor: Colors.black,
                            unselectedLabelColor: Colors.grey,
                            indicatorColor: Colors.black,
                            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                            indicatorSize: TabBarIndicatorSize.label,
                            tabs: const [
                              Tab(text: 'US'),
                              Tab(text: 'UK'),
                              Tab(text: 'EU'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 48,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _currentSizes.length,
                      separatorBuilder: (context, index) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _ukuranYangDipilih = index;
                            });
                          },
                          child: Container(
                            width: 60,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _ukuranYangDipilih == index ? Colors.orange.shade800 : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _currentSizes[index],
                              style: TextStyle(
                                color: _ukuranYangDipilih == index ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Deskripsi, Pengiriman, dan Ulasan
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  ExpansionTile(
                    title: const Text(
                      'Description',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Text(
                          widget.product['description'] ?? 'No description available.',
                          style: const TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: const Text(
                      'Free Delivery and Returns',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Text(
                          'Enjoy free standard delivery on all orders. Free returns are available within 30 days of purchase.',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ],
                  ),

                  // Bagian "See Reviews" yang baru
                  ExpansionTile(
                    title: const Text(
                      'See Reviews',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    initiallyExpanded: true, // Untuk membuka secara default seperti di gambar
                    children: [
                      ..._productReviews.map((review) => _buildReviewItem(review)),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          // TODO: Implementasi navigasi ke halaman semua ulasan
                        },
                        child: const Text(
                          'More Reviews',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.bookmark_border),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _addToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Add to Cart',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}