

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled15/model/eat.dart';
import 'package:untitled15/pages/eat_detail_page.dart';

class EatWidget extends StatelessWidget{
  final String iD;
  final String title;
  final String imageUrl;
  final int duration;
  final Complexity complexity;
  final Affordability affordability;

  const EatWidget({super.key, required this.iD, required this.title, required this.imageUrl, required this.duration, required this.complexity, required this.affordability});

  String get complexityText{
    switch (complexity) {
      case Complexity.Simple:
      return 'простое';
      case Complexity.Challenging:
      return 'среднее';
      case Complexity.Hard:
      return 'сложное';
    }
  }

String get affordabilityText {
  switch (affordability) {
      case Affordability.Affordable:
      return 'бюджетно';
      case Affordability.Pricey:
      return 'приемлемо';
      case Affordability.Luxurious:
      return 'дорого';
    }
}

void selectEat (BuildContext context){
Navigator.of(context)
.pushNamed(EatDetailPage.routeName, arguments: iD)
.then((value){
  if (value != null){}
});
}

@override
Widget build(BuildContext context){
  return InkWell(
    onTap: () => selectEat(context),
    child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15)
      ),
      elevation: 4,
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15)
                ),
                child: Image.network(imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover,),
              ),
              Positioned(
                bottom: 20,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                  width: 300,
                  color: Colors.black54,
                  child: Text(
                    title, softWrap: true,
                    overflow: TextOverflow.fade,
                    style: const TextStyle(fontSize: 26, color: Colors.white),
                  ),
                ),
                ),
            ],
          ),
          Padding(padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [const Icon(Icons.schedule),
              const SizedBox(width: 6,),
              Text('$duration min.'),
              ],
              ),
              Row(
            children: [
              const Icon(Icons.work_history_sharp),
              const SizedBox(width: 6,),
              Text(complexityText),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.currency_bitcoin),
              const SizedBox(width: 6,),
              Text(affordabilityText)
            ],
          )
            ],
          ),
          
          ),
        ],
      ),
    ),
  );
}

}