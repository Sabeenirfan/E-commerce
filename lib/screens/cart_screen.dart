import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> cart;
  final Function(Product) onDelete;
  final Function(Product, int) onUpdateQuantity;

  const CartScreen(this.cart, this.onDelete, this.onUpdateQuantity, {Key? key}) : super(key: key);

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double total = widget.cart.fold(0.0, (sum, item) => sum + item.product.price * item.quantity);
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: widget.cart.isEmpty
          ? Center(
        child: Text(
          "Nothing in your cart!",
          style: TextStyle(fontSize: 20),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: widget.cart.length,
              separatorBuilder: (_, __) => Divider(),
              itemBuilder: (_, i) {
                final item = widget.cart[i];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(item.product.img, width: 54, height: 54, fit: BoxFit.cover),
                  ),
                  title: Text(item.product.name),
                  subtitle: Row(
                    children: [
                      Text("\$${item.product.price}", style: TextStyle(color: Color(0xFF7C32FF), fontWeight: FontWeight.bold)),
                      SizedBox(width: 20),
                      Text("Qty:"),
                      SizedBox(width: 5),
                      DropdownButton<int>(
                        value: item.quantity,
                        items: List.generate(10, (index) => index + 1)
                            .map((q) => DropdownMenuItem(value: q, child: Text(q.toString())))
                            .toList(),
                        onChanged: (newQty) {
                          if (newQty != null) {
                            widget.onUpdateQuantity(item.product, newQty);
                            setState(() {});
                          }
                        },
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () {
                      widget.onDelete(item.product);
                      setState(() {});
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total:", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                    Text("\$${total.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 19, color: Color(0xFF7C32FF), fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF7C32FF),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    // Your checkout logic here
                  },
                  child: Text("Checkout", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
