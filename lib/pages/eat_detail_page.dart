import 'package:flutter/material.dart';
import 'package:untitled15/model/category_data.dart';

class EatDetailPage extends StatelessWidget {
static const routeName = '/eat-detail';

final Function toggleFavorite;
final Function isFavorite;

  const EatDetailPage({required this.toggleFavorite, required this.isFavorite});

Widget makeSectionTitle({context, title}) {
  return Container(
margin: const EdgeInsets.symmetric(vertical: 10),
child: Text(
  title, style: Theme.of(context).textTheme.titleLarge,
),
  );
}

Widget makeContainer({child}){
  return Container(
    margin: const EdgeInsets.all(10),
    padding: const EdgeInsets.all(10),
    height: 150,
    width: 300,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(10)
    ),
    child: child,
  );
}

  @override
  Widget build(BuildContext context) {
final eatId = ModalRoute.of(context)?.settings.arguments as String;
final selectedEat = EAT_DATA.firstWhere((element) => element.iD == eatId);

    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        title: Text(selectedEat.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              child: Image.network(selectedEat.imageUrl,
              fit: BoxFit.cover,),
            ),
            makeSectionTitle(
              context: context,
              title: 'Ингредиенты'
            ),
            makeContainer(
              child: ListView.builder(itemBuilder: (context, index) => Card(
                color: Theme.of(context).colorScheme.secondary,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Text(selectedEat.ingridients[index]),
                ),
              ),
              itemCount: selectedEat.ingridients.length,
              )
            ),
            makeSectionTitle(
              context: context,
              title: 'Способ приготовления',
            ),
            makeContainer(
              child: ListView.builder(itemBuilder: (context, index) => Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      child: Text('# ${index + 1}'),
                    ),
                    title: Text(selectedEat.steps[index]),
                  ),
                  const Divider(),
                ],
              ),
              itemCount: selectedEat.steps.length,
              )
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => toggleFavorite(eatId),
        child: isFavorite(eatId)
        ? const Icon(Icons.favorite)
        : const Icon(Icons.favorite_border)
      ),
    );
  }
}