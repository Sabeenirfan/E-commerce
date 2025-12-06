import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../widgets/nav_bar_icon.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';
import 'profile_screen.dart'; // ✅ Added import

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [
    Product("Wireless Headphones", 69.99, 4.5, "https://static3.webx.pk/files/68529/Images/61kfsu-cykl.-ac-sl1500--68529-0-180124040712888.jpg",    "High-quality wireless headphones with Bluetooth connectivity, long battery life, and immersive sound."),
    Product("Classic Watch", 120.00, 4.8, "https://m.media-amazon.com/images/I/61LtPc6nHuL._AC_SL1000_.jpg", "Elegant stainless steel watch with water resistance and stylish green dial. Perfect for formal and daily wear."),
    Product("Speakers", 54.99, 4.3, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSX5AVaXu493UvP3CuQlGQIaAOpSNszF8Oolw&s", "Powerful Bluetooth speakers designed for rich, room-filling sound. Enjoy deep bass, crisp highs, and wireless streaming for parties, movies, and daily listening."),
    Product("Coffee Maker", 99.99, 4.7, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF-uJoHXdx56BTTQ2ipVSvKe5hDEbk2ptdGQ&s","Modern coffee maker with one-touch brewing, precision temperature control, and a thermal carafe for keeping your coffee hot and fresh. Brew delicious cups every time, right at home."),
  ];

  List<CartItem> cart = [];

  void addToCart(Product prod) {
    setState(() {
      final index = cart.indexWhere((item) => item.product.name == prod.name);
      if (index != -1) {
        cart[index].quantity += 1;
      } else {
        cart.add(CartItem(product: prod));
      }
    });
  }

  void deleteFromCart(Product prod) {
    setState(() {
      cart.removeWhere((item) => item.product.name == prod.name);
    });
  }

  void updateQuantity(Product prod, int newQty) {
    setState(() {
      final index = cart.indexWhere((item) => item.product.name == prod.name);
      if (index != -1) {
        if (newQty <= 0) {
          cart.removeAt(index);
        } else {
          cart[index].quantity = newQty;
        }
      }
    });
  }

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    // ✅ Only Profile icon (last one) will open ProfileScreen
    if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) =>  ProfileScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    int totalQuantity = cart.fold(0, (sum, item) => sum + item.quantity);

    final List<Map<String, Object>> categories = [
      {"icon": Icons.local_offer, "label": "Deals"},
      {"icon": Icons.phone_android, "label": "Electronics"},
      {"icon": Icons.chair, "label": "Furniture"},
      {"icon": Icons.accessibility_new, "label": "Fashion"},
      {"icon": Icons.sports, "label": "Sports"},
      {"icon": Icons.home, "label": "Home"},
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text('ShopVista', style: TextStyle(color: Color(0xFF7C32FF), fontWeight: FontWeight.bold, fontSize: 26)),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Color(0xFF7C32FF)),
            onPressed: () {},
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Color(0xFF7C32FF)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CartScreen(cart, deleteFromCart, updateQuantity),
                    ),
                  );
                },
              ),
              if (totalQuantity > 0)
                Positioned(
                  right: 8,
                  top: 10,
                  child: Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      color: Color(0xFFF19A36),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$totalQuantity',
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        children: [
          // Banner carousel
          Container(
            height: 170,
            child: PageView(
              controller: PageController(viewportFraction: 0.88),
              children: [
                bannerWidget("Autumn Essentials", "Hot deals up to 50% OFF", "https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800&q=80"),
                bannerWidget("Winter Sale", "Cozy up with warm savings", "https://images.unsplash.com/photo-1513708927688-46e5a67c3ad7?w=800&q=80"),
              ],
            ),
          ),
          // Categories row
          Container(
            height: 70,
            margin: EdgeInsets.symmetric(vertical: 20),
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, idx) => SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final cat = categories[idx];
                return Column(
                  children: [
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: idx == 0 ? Color(0xFF7C32FF) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: idx == 0 ? null : Border.all(color: Colors.grey.shade200),
                        boxShadow: idx == 0
                            ? [BoxShadow(color: Color(0x447C32FF), blurRadius: 8, offset: Offset(0, 4))]
                            : [],
                      ),
                      child: Icon(cat["icon"] as IconData, color: idx == 0 ? Colors.white : Color(0xFF7C32FF), size: 22),
                    ),
                    SizedBox(height: 5),
                    Text(cat["label"] as String,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87)),
                  ],
                );
              },
            ),
          ),
          // Popular products
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Text("Popular Products",
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.black87)),
          ),
          GridView.builder(
            itemCount: products.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(20),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, idx) {
              final prod = products[idx];
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(prod)));
                },
                child: buildProductCard(prod),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 26),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 24)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(onTap: () => _onItemTapped(0), child: NavBarIcon(icon: Icons.home, selected: _selectedIndex == 0)),
            GestureDetector(onTap: () => _onItemTapped(1), child: NavBarIcon(icon: Icons.search, selected: _selectedIndex == 1)),
            GestureDetector(onTap: () => _onItemTapped(2), child: NavBarIcon(icon: Icons.favorite_outline, selected: _selectedIndex == 2)),
            GestureDetector(onTap: () => _onItemTapped(3), child: NavBarIcon(icon: Icons.person_outline, selected: _selectedIndex == 3)),
          ],
        ),
      ),
    );
  }

  Widget bannerWidget(String title, String description, String url) {
    return Container(
      margin: EdgeInsets.only(right: 16, left: 16, top: 10, bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 6))],
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        alignment: Alignment.bottomLeft,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black38],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
            SizedBox(height: 2),
            Text(description, style: TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget buildProductCard(Product prod) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 12, offset: Offset(0, 5))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.network(prod.img, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(prod.name,
                    maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star, color: Color(0xFFF19A36), size: 16),
                    SizedBox(width: 3),
                    Text('${prod.rating}', style: TextStyle(fontSize: 13, color: Colors.grey[700])),
                  ],
                ),
                SizedBox(height: 5),
                Text(
                  "\$${prod.price}",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF7C32FF)),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: EdgeInsets.only(bottom: 8, right: 8),
              decoration: BoxDecoration(
                color: Color(0xFF7C32FF),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(13), bottomRight: Radius.circular(18)),
              ),
              padding: EdgeInsets.all(8),
              child: GestureDetector(
                onTap: () => addToCart(prod),
                child: Icon(Icons.shopping_bag, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
