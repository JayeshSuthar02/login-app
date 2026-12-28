import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTe3pqrAMuNdVLVLSMsZXqPrOzAoiyEMojGnqO8UIIE6Q&s';
    return Drawer(
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.deepPurple),
                margin: EdgeInsets.zero,
                accountName: Text('Jayesh'),
                accountEmail: Text('Jayesh@gmail.com'),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage(imageUrl),
                ),
              ),
            ),
            drawerList('Home', CupertinoIcons.home),
            drawerList('Profile', CupertinoIcons.profile_circled),
            drawerList('Email', CupertinoIcons.mail),
          ],
        ),
      ),
    );
  }
}

Widget drawerList(String title, IconData icon) {
  return ListTile(
    leading: Icon(icon, color: Colors.white),
    title: Text(
      title,
      style: TextStyle(color: Colors.white),
      textScaleFactor: 1.2,
    ),
  );
}
