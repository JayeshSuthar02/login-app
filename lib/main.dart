import 'package:login_app/screens/auth/login_screen.dart';
import 'package:login_app/widgets/themes.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: Mytheme.lightTheme(),
      darkTheme: Mytheme.darkTheme(),
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
