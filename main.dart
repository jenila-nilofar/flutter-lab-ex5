import 'package:flutter/material.dart';

void main() {
  runApp(ShoppingApp());
}

class ShoppingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping Cart Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: CartScreen(),
    );
  }
}

class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _item1Controller = TextEditingController(text: "2");
  final TextEditingController _item2Controller = TextEditingController(text: "1");
  final TextEditingController _item3Controller = TextEditingController(text: "3");

  final double item1Price = 499.0;
  final double item2Price = 299.0;
  final double item3Price = 199.0;

  double calculateTotal() {
    return (int.parse(_item1Controller.text) * item1Price) +
        (int.parse(_item2Controller.text) * item2Price) +
        (int.parse(_item3Controller.text) * item3Price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FA),
      appBar: AppBar(
        title: const Text("Shopping Cart"),
        backgroundColor: Colors.amber[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildCartField("T-Shirt (₹499)", _item1Controller),
            buildCartField("Jeans (₹299)", _item2Controller),
            buildCartField("Shoes (₹199)", _item3Controller),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () {
                double total = calculateTotal();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CheckoutScreen(total: total),
                  ),
                );
              },
              child: const Text("Proceed to Checkout",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCartField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.shopping_bag_outlined),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}

class CheckoutScreen extends StatelessWidget {
  final double total;

  const CheckoutScreen({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    bool overspending = total > 1000; // Warning threshold

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FA),
      appBar: AppBar(
        title: const Text("Checkout Summary"),
        backgroundColor: Colors.amber[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSummaryTile(Icons.shopping_bag, "T-Shirt", "2 × ₹499 = ₹998"),
            buildSummaryTile(Icons.shopping_bag, "Jeans", "1 × ₹299 = ₹299"),
            buildSummaryTile(Icons.shopping_bag, "Shoes", "3 × ₹199 = ₹597"),
            const Divider(thickness: 1.5),
            buildSummaryTile(Icons.attach_money, "Total Amount", "₹${total.toStringAsFixed(2)}",
                color: overspending ? Colors.red : Colors.black),
            const SizedBox(height: 15),
            if (overspending)
              const Text(
                "Warning: you are overspending 💸",
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Purchase Confirmed ✅")),
                  );
                },
                child: const Text("Confirm Purchase",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSummaryTile(IconData icon, String title, String subtitle,
      {Color color = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange[800]),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        subtitle: Text(subtitle,
            style: TextStyle(fontSize: 15, color: color, fontWeight: FontWeight.w500)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        tileColor: Colors.white,
      ),
    );
  }
}
