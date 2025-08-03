import 'package:flutter/material.dart';
import 'package:untitled15/model/eat.dart';
import 'package:untitled15/pages/categories_page.dart';
import 'package:untitled15/pages/favourite_page.dart';
import 'package:untitled15/widgets/main_drawer.dart';

class TabsPage extends StatefulWidget {
final List<Eat> favoriteEat;

  const TabsPage({required this.favoriteEat});

  @override
  State<TabsPage> createState() => _TabsPageState();
}

class _TabsPageState extends State<TabsPage> {
  late final List<Map<String, Object>> _pages;
  int _selectedPageIndex = 0;

@override
void initState(){
  _pages = [
{'page': const CategoriesPage(),
'title': 'Практическая работа',
},
{'page': FavoritePage(favoriteEat: widget.favoriteEat),
'title': 'Избранное',
},
  ];
  super.initState();
}

void _selectPage(int index){
  setState(() {
    _selectedPageIndex = index;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(_pages[_selectedPageIndex]['title'] as String),
      ),
      drawer: const Drawer(
        child: MainDrawer(),
      ),
      body: _pages[_selectedPageIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        backgroundColor: Colors.blue,
        unselectedItemColor: Colors.white,
        selectedItemColor: Colors.black,
        currentIndex: _selectedPageIndex,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt_sharp), label: 'Рецепты', backgroundColor: Colors.blue),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Избранное', backgroundColor: Colors.blue),
        ],
      ),
    );
  }
}