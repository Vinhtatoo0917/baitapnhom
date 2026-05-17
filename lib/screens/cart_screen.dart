import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'success_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.items.values.toList();
    final itemTotal = cart.totalAmount;
    const discount = 18.0;
    final tax = (itemTotal - discount) * 0.08;
    const delivery = 30.0;
    final totalPay = itemTotal > 0 ? (itemTotal - discount + tax + delivery) : 0.0;

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Cart', style: TextStyle(color: Color(0xFFC62828), fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: cart.items.isEmpty
          ? const Center(child: Text('Giỏ hàng trống!'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (ctx, i) {
                      final item = items[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(15),
                        color: Colors.white,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(item.food.name, style: const TextStyle(color: Color(0xFFC62828), fontSize: 16, fontWeight: FontWeight.bold)),
                            ),
                            Container(
                              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, color: Colors.green, size: 20),
                                    onPressed: () => cart.removeSingleItem(item.food.id),
                                  ),
                                  Text('${item.quantity}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                  IconButton(
                                    icon: const Icon(Icons.add, color: Colors.green, size: 20),
                                    onPressed: () => cart.addItem(item.food),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text('₹ ${item.totalPrice.toStringAsFixed(0)}', textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Bill Receipt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      _buildReceiptRow('Items Total', '₹ ${itemTotal.toStringAsFixed(0)}'),
                      _buildReceiptRow('Offer Discount', '-₹ $discount'),
                      _buildReceiptRow('Taxes (8%)', '₹ ${tax.toStringAsFixed(2)}'),
                      _buildReceiptRow('Delivery Charges', '₹ $delivery'),
                      const Divider(),
                      _buildReceiptRow('Total Pay', '₹ ${totalPay.toStringAsFixed(2)}', isBold: true),
                    ],
                  ),
                ),
                SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 60,
                          color: Colors.grey.shade300,
                          child: Center(child: Text('₹ ${totalPay.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC62828)))),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, '/success');
                            cart.clearCart();
                          },
                          child: Container(
                            height: 60,
                            color: Colors.green.shade800,
                            child: const Center(child: Text('Proceed To Pay', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildReceiptRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
