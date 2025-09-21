import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baqala Store',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomePage(),
    );
  }
}

class Product {
  final String name;
  final double price;
  final String image;

  Product({required this.name, required this.price, required this.image});
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // قائمة المنتجات
  final List<Product> products = [
    Product(name: "تفاح", price: 5.0, image: "assets/apple.jpg"),
    Product(name: "موز", price: 4.0, image: "assets/banana.jpg"),
    Product(name: "طماطم", price: 3.0, image: "assets/tomato.jpg"),
    Product(name: "لبن", price: 7.0, image: "assets/milk.jpg"),
    Product(name: "رز", price: 8.0, image: "assets/rice.jpg"),
  ];

  List<Product> cart = [];

  // إضافة منتج إلى السلة
  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
  }

  // الذهاب إلى صفحة السلة
  void goToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartPage(cart: cart)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('بقالة',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
       actions: [
  IconButton(
    icon: Icon(Icons.shopping_cart),
    onPressed: goToCart,
  ),
  IconButton(
    icon: Icon(Icons.view_module), // زر layouts
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LayoutsDemoPage()),
      );
    },
  ),
],

      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.asset(product.image, width: 50),
            title: Text(product.name),
            subtitle: Text("سعر: \$${product.price}"),
            trailing: IconButton(
              icon: Icon(Icons.add_shopping_cart),
              onPressed: () => addToCart(product),
            ),
          );
        },
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  final List<Product> cart;

  CartPage({required this.cart});

  @override
  Widget build(BuildContext context) {
    double total = cart.fold(0, (sum, product) => sum + product.price);

    return Scaffold(
      appBar: AppBar(
        title: Text("سلة المشتريات"),
      ),
      body: cart.isEmpty
          ? Center(child: Text("السلة فارغة"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final product = cart[index];
                      return ListTile(
                        leading: Image.asset(product.image, width: 50),
                        title: Text(product.name),
                        subtitle: Text("سعر: \$${product.price}"),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "المجموع الكلي: \$${total.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
    );
  }
}
class LayoutsDemoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('أنواع Layouts في Flutter')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ✅ GridView
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("🔲 GridView Layout", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            Container(
              height: 200,
              child: GridView.count(
                crossAxisCount: 3,
                children: List.generate(6, (index) {
                  return Container(
                    margin: EdgeInsets.all(4),
                    color: Colors.green[100 * ((index % 5) + 1)],
                    child: Center(child: Text('عنصر ${index + 1}')),
                  );
                }),
              ),
            ),

            // ✅ Stack
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("📐 Stack Layout", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            Container(
              height: 150,
              width: double.infinity,
              child: Stack(
                children: [
                  Container(
                    height: 150,
                    color: Colors.orange[200],
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text("زر فوق الصورة"),
                    ),
                  )
                ],
              ),
            ),

            // ✅ Wrap
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("📦 Wrap Layout", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                Chip(label: Text("تفاح")),
                Chip(label: Text("موز")),
                Chip(label: Text("لبن")),
                Chip(label: Text("رز")),
                Chip(label: Text("طماطم")),
                Chip(label: Text("ماء")),
                Chip(label: Text("بيض")),
              ],
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
