import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Рефакторинг')), body: const RefactorDemo())));
class RefactorDemo extends StatelessWidget {
const RefactorDemo({super.key});
Widget _buildItem(String title) => ListTile(leading: const Icon(Icons.star), title: Text(title));
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const Text('Было: метод _buildItem()'),
_buildItem('Пункт 1'),
const Divider(),
const Text('Стало: отдельный StatelessWidget ItemTile'),
const ItemTile(title: 'Пункт 1'),
const Divider(),
const Text('Выигрыш: у виджета есть собственный Element и граница пересборки, а конструктор с const позволяет Flutter не вызывать build() повторно, если конфигурация не изменилась. Метод всегда выполняется заново целиком при каждом build() родителя.'),
],
);
}
}
class ItemTile extends StatelessWidget {
const ItemTile({super.key, required this.title});
final String title;
@override
Widget build(BuildContext context) => ListTile(leading: const Icon(Icons.star), title: Text(title));
}
