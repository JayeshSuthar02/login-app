import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class Mytheme {
  static ThemeData lightTheme() => ThemeData(
    fontFamily: GoogleFonts.lato().fontFamily,
    appBarTheme: AppBarTheme(color: Colors.white, elevation: 0.0),
  );

  static ThemeData darkTheme() => ThemeData(brightness: Brightness.dark);
}
