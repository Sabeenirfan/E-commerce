import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen(this.product, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),  // Title is product name
        // Back arrow is shown by default
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                product.img,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(product.name,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 6),
                Text('${product.rating}', style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 8),
            Text('\$${product.price}',
                style: TextStyle(
                    color: Colors.purple,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text(product.description,
                style: TextStyle(fontSize: 16, color: Colors.grey[800])),
            const Spacer(),
            // Add other details, e.g., add to cart button
          ],
        ),
      ),
    );
  }
}
