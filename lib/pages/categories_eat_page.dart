import 'package:flutter/material.dart';
import 'package:untitled15/model/eat.dart';
import 'package:untitled15/widgets/eat_widget.dart';

class CategoriesEatPage extends StatefulWidget {
  static const routeName = '/category-eat';
  final List<Eat> availableEat;

  const CategoriesEatPage({required this.availableEat});

  @override
  State<CategoriesEatPage> createState() => _CategoriesEatPageState();
}

class _CategoriesEatPageState extends State<CategoriesEatPage>{
  String? title;
  late List<Eat> displayEat;
  var _loadedInitData = false;

  @override
  void initState(){
    super.initState();
  }

  @override
  void didChangeDependencies(){
    if (!_loadedInitData) {
      final routeArgs = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
      title = routeArgs['title'] as String?;
      final iD = routeArgs['iD'] as String?;
      displayEat = widget.availableEat.where((eat) {
        return eat.categories.contains(iD);
      }).toList();
      _loadedInitData = true;
    }
    super.didChangeDependencies();
  }

    void _removeEat(String eatID){
      setState(() {
        displayEat.removeWhere((element) => element.iD == eatID);
      });
    }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: ListView.builder(
        itemCount: displayEat.length,
        itemBuilder: ((context, index){
        return EatWidget(iD: displayEat[index].iD, title: displayEat[index].title, imageUrl: displayEat[index].imageUrl, 
        duration: displayEat[index].duration, complexity: displayEat[index].complexity, 
        affordability: displayEat[index].affordability);
      }
      )),
    );
  }
}
