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
        color: Theme.of(context).drawerTheme.backgroundColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).drawerTheme.backgroundColor,
                ),
                margin: EdgeInsets.zero,
                accountName: Text(
                  'Jayesh',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                accountEmail: Text(
                  'Jayesh@gmail.com',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage(imageUrl),
                ),
              ),
            ),
            drawerList('Home', CupertinoIcons.home, context),
            drawerList('Profile', CupertinoIcons.profile_circled, context),
            drawerList('Email', CupertinoIcons.mail, context),
          ],
        ),
      ),
    );
  }
}

Widget drawerList(String title, IconData icon, BuildContext context) {
  return ListTile(
    leading: Icon(icon, color: Theme.of(context).colorScheme.onSurface),
    title: Text(
      title,
      style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
      textScaleFactor: 1.2,
    ),
  );
}
