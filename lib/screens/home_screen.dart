import 'dart:convert';

import 'package:login_app/models/product_model.dart';
import 'package:login_app/widgets/drawer.dart';
import 'package:login_app/widgets/product_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void initState() {
    super.initState();
    loadData();
  }

  Future<List<ProductModel>> loadData() async {
    final Url = 'https://dummyjson.com/products';

    final response = await http.get(Uri.parse(Url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List products = data['products'];
      return products.map((items) {
        return ProductModel.fromJson(items);
      }).toList();
    } else {
      throw Exception('Error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        centerTitle: true,
        title: Text(
          'Home',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 26),
        ),
      ),
      drawer: DrawerPage(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search Products...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: FutureBuilder<List<ProductModel>>(
                  future: loadData(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Text('Error ${snapshot.error}');
                    }
                    if (!snapshot.hasData) {
                      return Text('No Data Found');
                    }
                    final products = snapshot.data!;
                    return ProductWidget(products: products);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
