enum Complexity {
  Simple,
  Challenging,
  Hard,
}

enum Affordability{
  Affordable,
  Pricey,
  Luxurious,
}

class Eat{
  final String iD;
  final List<String> categories;
  final String title;
  final String imageUrl;
  final List<String> ingridients;
  final List<String> steps;
  final int duration;
  final Complexity complexity;
  final Affordability affordability;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegan;
  final bool isVegetarian;

  Eat({required this.iD, required this.categories, required this.title, 
  required this.imageUrl, required this.ingridients, required this.steps, 
  required this.duration, required this.complexity, required this.affordability, 
  required this.isGlutenFree, required this.isLactoseFree, required this.isVegan, 
  required this.isVegetarian});
}