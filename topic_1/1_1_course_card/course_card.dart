import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Карточка курса')), body: const Padding(padding: EdgeInsets.all(16), child: CourseCard(title: 'Flutter с нуля', teacher: 'Иван Петров', oldPrice: 5000, newPrice: 3500)))));
class CourseCard extends StatelessWidget {
const CourseCard({super.key, required this.title, required this.teacher, required this.oldPrice, required this.newPrice});
final String title;
final String teacher;
final double oldPrice;
final double newPrice;
@override
Widget build(BuildContext context) {
final discount = ((1 - newPrice / oldPrice) * 100).round();
return Card(
child: ListTile(
title: Text(title),
subtitle: Text('$teacher  •  скидка $discount%'),
trailing: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.end,
children: [
Text('${oldPrice.toStringAsFixed(0)} ₽', style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)),
Text('${newPrice.toStringAsFixed(0)} ₽', style: const TextStyle(fontWeight: FontWeight.bold)),
],
),
),
);
}
}
