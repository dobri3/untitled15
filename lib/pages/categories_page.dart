import 'package:flutter/material.dart';
import 'package:untitled15/model/category_data.dart';
import 'package:untitled15/widgets/category_widget.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
      childAspectRatio: 3 / 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20),
      children: CATEGORY_DATA
      .map((data) => CategoryWidget(
        title: data.title,
        color: data.color,
        iD: data.id,
      ),
      ).toList(),
      );
  }
}