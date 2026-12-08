import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('ObjectKey')), body: const ObjectKeyDemo())));
class CatalogItem {
const CatalogItem(this.sku, this.name);
final String sku;
final String name;
@override
bool operator ==(Object other) => other is CatalogItem && other.sku == sku && other.name == name;
@override
int get hashCode => Object.hash(sku, name);
}
class CounterRow extends StatefulWidget {
const CounterRow({super.key, required this.item});
final CatalogItem item;
@override
State<CounterRow> createState() => _CounterRowState();
}
class _CounterRowState extends State<CounterRow> {
int _count = 0;
@override
Widget build(BuildContext context) {
return ListTile(title: Text(widget.item.name), trailing: TextButton(onPressed: () => setState(() => _count++), child: Text('Нажато: $_count')));
}
}
class ObjectKeyDemo extends StatefulWidget {
const ObjectKeyDemo({super.key});
@override
State<ObjectKeyDemo> createState() => _ObjectKeyDemoState();
}
class _ObjectKeyDemoState extends State<ObjectKeyDemo> {
List<CatalogItem> _items = [const CatalogItem('a1', 'Наушники'), const CatalogItem('b2', 'Мышь')];
@override
Widget build(BuildContext context) {
return ListView(
children: [
const ListTile(title: Text('ObjectKey: сравнение по идентичности экземпляра')),
for (final item in _items) CounterRow(key: ObjectKey(item), item: item),
const ListTile(title: Text('ValueKey: сравнение по == (по набору свойств)')),
for (final item in _items) CounterRow(key: ValueKey(item), item: item),
Padding(padding: const EdgeInsets.all(16), child: FilledButton(onPressed: () => setState(() => _items = [for (final item in _items) CatalogItem(item.sku, item.name)]), child: const Text('Загрузить заново (новые экземпляры)'))),
const Padding(padding: EdgeInsets.all(16), child: Text('Нажмите на счётчики, затем обновите данные: у ObjectKey счётчики сбросятся, потому что экземпляры новые, у ValueKey сохранятся, потому что свойства равны. Для сравнения по набору свойств нужен именно ValueKey с переопределённым ==.')),
],
);
}
}
