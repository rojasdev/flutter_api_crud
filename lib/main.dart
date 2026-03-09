import 'package:flutter/material.dart';
import 'api_service.dart';
import 'product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  List<Product> products = [];

  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();

  // ignore: strict_top_level_inference
  loadProducts() async {
    products = await ApiService.fetchProducts();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter CRUD Demo")),

      body: Column(
        children: [

          // Form
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Name")),
                TextField(controller: priceCtrl, decoration: InputDecoration(labelText: "Price")),

                ElevatedButton(
                  onPressed: () async {
                    await ApiService.createProduct(
                      nameCtrl.text,
                      priceCtrl.text,
                    );
                    loadProducts();
                  },
                  child: Text("Add"),
                )
              ],
            ),
          ),

          Divider(),

          // List
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (c, i) {
                final p = products[i];

                return ListTile(
                  title: Text(p.name),
                  subtitle: Text(p.price),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () async {
                          nameCtrl.text = p.name;
                          priceCtrl.text = p.price;

                          await ApiService.updateProduct(
                            p.id,
                            nameCtrl.text,
                            priceCtrl.text,
                          );

                          loadProducts();
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () async {
                          await ApiService.deleteProduct(p.id);
                          loadProducts();
                        },
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
