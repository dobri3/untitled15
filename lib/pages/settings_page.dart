import 'package:flutter/material.dart';
import 'package:untitled15/widgets/main_drawer.dart';

class SettingsPage extends StatefulWidget {
static const routeName = '/settings';
final Function saveSettings;
final Map<String, bool> setSettings;

  const SettingsPage({required this.saveSettings, required this.setSettings});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
var _glutenFree = false;
var _vegetarian = false;
var _vegan = false;
var _lactoseFree = false;

@override
void initState(){
  _glutenFree = widget.setSettings['gluten']!;
  _vegetarian = widget.setSettings['vegetarian']!;
  _vegan = widget.setSettings['vegan']!;
  _lactoseFree = widget.setSettings['lactose']!;
  super.initState();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  centerTitle: true,
  title: const Text('Практическая работа'),
  actions: [
    IconButton(onPressed: (){
      final selectedSettings = {
        'gluten': _glutenFree,
        'lactose': _lactoseFree,
        'vegetarian': _vegetarian,
        'vegan': _vegan,
      };
      widget.saveSettings(selectedSettings);
    }, icon: const Icon(Icons.save_sharp)),
  ],
),
drawer: const MainDrawer(),
body: Column(
  children: [
    Container(
      padding: const EdgeInsets.all(20),
      child: Text(
        'Настроить подборку рецептов',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    ),
    Expanded(child: ListView(
      children: [
        SwitchListTile(value: _glutenFree,
        activeColor: Colors.blue,
        onChanged: (value){
          setState(() {
            _glutenFree = value;
          });
        },
        title: const Text('Без глютена', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
        subtitle: const Text('Выбрать рецепты без глютена'),
        ),
        
        SwitchListTile(value: _vegetarian,
        activeColor: Colors.blue,
        onChanged: (value){
          setState(() {
            _vegetarian = value;
          });
        },
        title: const Text('Для вегетарианцев', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
        subtitle: const Text('Выбрать рецепты для вегетарианцев'),
        ),

        SwitchListTile(value: _vegan,
        activeColor: Colors.blue,
        onChanged: (value){
          setState(() {
            _vegan = value;
          });
        },
        title: const Text('Для веганов', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
        subtitle: const Text('Выбрать рецепты для веганов'),
        ),

        SwitchListTile(value: _lactoseFree,
        activeColor: Colors.blue,
        onChanged: (value){
          setState(() {
            _lactoseFree = value;
          });
        },
        title: const Text('Без лактозы', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
        subtitle: const Text('Выбрать рецепты без лактозы'),
        ),
      ],
    ))
  ],
),
    );
  }
}