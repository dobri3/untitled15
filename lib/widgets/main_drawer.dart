import 'package:flutter/material.dart';
import 'package:untitled15/pages/settings_page.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            alignment: Alignment.centerLeft,
            color: Colors.blue,
            child: const Text('Практическая работа', style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: Colors.white
            ),),
          ),
          const SizedBox(height: 20,),
          ListTile(
            leading: const Icon(Icons.restaurant_menu, color: Colors.blue, size: 26,),
            title: const Text(
              'Рецепты',
              style: TextStyle(
                fontSize: 24,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.blue, size: 26,),
            title: const Text('Настройки', style: TextStyle(
                fontSize: 24,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
              ),
              onTap: () {
                Navigator.of(context).pushReplacementNamed(SettingsPage.routeName);
              },
          )
        ],
      ),
    );
  }
}