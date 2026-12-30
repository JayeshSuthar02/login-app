import 'package:login_app/models/product_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailsScreen extends StatefulWidget {
  final ProductModel products;
  const HomeDetailsScreen({super.key, required this.products});

  @override
  State<HomeDetailsScreen> createState() => _HomeDetailsScreenState();
}

class _HomeDetailsScreenState extends State<HomeDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.network(widget.products.thumbnail, fit: BoxFit.cover),
              Expanded(
                child: VxArc(
                  height: 50,
                  arcType: VxArcType.convey,
                  edge: VxEdge.top,

                  child: Container(color: Colors.blue.shade300),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
