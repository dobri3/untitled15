import 'package:flutter/material.dart';
import 'package:untitled15/model/category.dart';
import 'package:untitled15/model/eat.dart';

List<Category> CATEGORY_DATA = const [
Category(id: 'c1', title: 'italian flavour', color: Colors.purple),
Category(id: 'c2', title: 'fast and easy', color: Colors.purple),
Category(id: 'c3', title: 'hamburgers', color: Colors.purple),
Category(id: 'c4', title: 'german flavour', color: Colors.purple),
Category(id: 'c5', title: 'easy and interesting', color: Colors.purple),
Category(id: 'c6', title: 'exotic flavour', color: Colors.purple),
Category(id: 'c7', title: 'breakfast', color: Colors.purple),
Category(id: 'c8', title: 'indian flavour', color: Colors.purple),
Category(id: 'c9', title: 'french flavour', color: Colors.purple),
Category(id: 'c10', title: 'summer', color: Colors.purple),

];

List<Eat> EAT_DATA = [
Eat(iD: 'm1', categories: ['c1', 'c2',], title: 'Спагетти болоньезе с фаршем',
 imageUrl: 'https://vsegda-pomnim.com/uploads/posts/2024-01/thumbs/1704321470_vsegda-pomnim-com-p-puer-rastenie-foto-22.jpg', 
 ingridients: ['400 гр фарша', '250 гр спагетти'], 
 steps: ['сделать то то то то то то то', 
'сделать сё сё сё сё сё сё сё сё сё сё сё сё сё сё сё сё сё сё сё', 'варить 20 минут'],
 duration: 20, complexity: Complexity.Simple, affordability: Affordability.Affordable, isGlutenFree: false, 
 isLactoseFree: true, isVegan: false, isVegetarian: false)
];