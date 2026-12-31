import 'package:login_app/models/product_model.dart';
import 'package:login_app/screens/home_details_screen.dart';
import 'package:material_ui/material_ui.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key, required this.products});
  final List<ProductModel> products;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.6,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final item = products[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          shadowColor: Theme.of(context).shadowColor,
          elevation: 0.9,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          color: Theme.of(context).shadowColor,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeDetailsScreen(products: item),
                ),
              );
            },
            child: GridTile(
              header: Container(
                decoration: BoxDecoration(
                    color: Colors.deepPurple
                ),
                padding: EdgeInsets.all(8),
                child: Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              footer: Container(
                color: Theme.of(context).shadowColor,
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          '₹${item.discountPercentage}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '₹${item.price}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(item.description, maxLines: 2, softWrap: true,style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface
                    ),),
                  ],
                ),
              ),

              child: Hero(
                tag: item.id,
                child: Image.network(item.thumbnail, fit: BoxFit.contain),
              ),
            ),
          ),
        );
      },
    );
  }
}
