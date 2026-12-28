import 'package:login_app/widgets/drawer.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Home',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 26),
        ),
      ),
      drawer: DrawerPage(),
      body: SafeArea(child: Center(child: Text('HomeScreen'))),
    );
  }
}
