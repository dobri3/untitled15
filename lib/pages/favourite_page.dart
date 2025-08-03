import 'package:flutter/material.dart';
import 'package:untitled15/model/eat.dart';
import 'package:untitled15/widgets/eat_widget.dart';

class FavoritePage extends StatelessWidget {
final List<Eat> favoriteEat;


  const FavoritePage({required this.favoriteEat});

  @override
  Widget build(BuildContext context) {
    if (favoriteEat.isEmpty){
      return const Center(
        child: Text('Список пуст:('),
      );
    } else {
      return ListView.builder(itemBuilder: ((context, index) {
return EatWidget(iD: favoriteEat[index].iD, title: favoriteEat[index].title,
 imageUrl: favoriteEat[index].imageUrl, duration: favoriteEat[index].duration, 
 complexity: favoriteEat[index].complexity, affordability: favoriteEat[index].affordability);
      }),
      itemCount: favoriteEat.length,
      
      );
    }
  }
}