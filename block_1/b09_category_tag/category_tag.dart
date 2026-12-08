import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Категории')), body: const CategoriesDemo())));
class CategoryTag extends StatelessWidget {
const CategoryTag({super.key, required this.name, required this.count, required this.onTap});
final String name;
final int count;
final VoidCallback onTap;
@override
Widget build(BuildContext context) {
return InkWell(
borderRadius: BorderRadius.circular(24),
onTap: onTap,
child: Container(
padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey)),
child: Row(mainAxisSize: MainAxisSize.min, children: [Text(name), const SizedBox(width: 8), CircleAvatar(radius: 12, backgroundColor: Colors.grey.shade400, child: Text('$count', style: const TextStyle(fontSize: 12, color: Colors.white)))]),
),
);
}
}
class CategoriesDemo extends StatefulWidget {
const CategoriesDemo({super.key});
@override
State<CategoriesDemo> createState() => _CategoriesDemoState();
}
class _CategoriesDemoState extends State<CategoriesDemo> {
String _selected = 'не выбрана';
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Wrap(spacing: 8, children: [for (final entry in {'Телефоны': 24, 'Ноутбуки': 12, 'Наушники': 31}.entries) CategoryTag(name: entry.key, count: entry.value, onTap: () => setState(() => _selected = entry.key))]),
const SizedBox(height: 16),
Text('Выбрана: $_selected'),
],
),
);
}
}
