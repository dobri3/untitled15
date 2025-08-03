import 'package:flutter/material.dart';
import 'package:untitled15/model/category_data.dart';
import 'package:untitled15/model/eat.dart';
import 'package:untitled15/pages/categories_eat_page.dart';
import 'package:untitled15/pages/categories_page.dart';
import 'package:untitled15/pages/eat_detail_page.dart';
import 'package:untitled15/pages/settings_page.dart';
import 'package:untitled15/pages/tabs_page.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
Map<String, bool> _settings = {
'gluten': false,
'lactose': false,
'vegetarian': false,
'vegan': false,
};

List<Eat> _availableEat = EAT_DATA;
List<Eat> _favoriteEat = [];

void _setSettings(Map<String, bool> settingsData) {
  setState(() {
    _settings = settingsData;
    _availableEat = EAT_DATA.where((element) {
      if (_settings['gluten']! && !element.isGlutenFree){
        return false;
      }
      if (_settings['lactose']! && !element.isLactoseFree){
        return false;
      }
      if (_settings['vegetarian']! && !element.isVegetarian){
        return false;
      }
      if (_settings['vegan']! && !element.isVegan){
        return false;
      }
      return true;
    }).toList();
  });
}

void _toggleFavorite(String eatID){
  final eatIndex = _favoriteEat.indexWhere((element) => element.iD == eatID);
  if (eatIndex>=0){
    setState(() {
      _favoriteEat.removeAt(eatIndex);
    });
  } else {
    _favoriteEat.add(EAT_DATA.firstWhere((element) => element.iD == eatID));
  }
}

bool _isEatFavorite(String iD){
  return _favoriteEat.any((element) => element.iD == iD);
}
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Практическая работа',
      theme: ThemeData(
        canvasColor: const Color.fromRGBO(221, 236, 255, 1),
        textTheme: ThemeData.light().textTheme.copyWith(
          bodyLarge: const TextStyle(
            color: Color.fromRGBO(20, 51, 51, 1)
          ),
          titleMedium: const TextStyle(
            color: Color.fromRGBO(20, 51, 51, 1)
          ),
          titleLarge: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
          ),
        ),
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
        .copyWith(secondary: const Color.fromRGBO(236, 128, 0, 1)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => TabsPage(favoriteEat: _favoriteEat),
        CategoriesEatPage.routeName: (context) => CategoriesEatPage(availableEat: _availableEat),
        EatDetailPage.routeName:(context) => EatDetailPage(toggleFavorite: _toggleFavorite, isFavorite: _isEatFavorite),
        SettingsPage.routeName:(context) => SettingsPage(saveSettings: _setSettings, setSettings: _settings)
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (ctx) => const CategoriesPage());
      }
    );
  }
}