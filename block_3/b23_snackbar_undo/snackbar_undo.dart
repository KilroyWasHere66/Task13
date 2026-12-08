import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Undo')), body: const UndoDemo())));
class UndoDemo extends StatefulWidget {
const UndoDemo({super.key});
@override
State<UndoDemo> createState() => _UndoDemoState();
}
class _UndoDemoState extends State<UndoDemo> {
final List<String> _items = <String>['Письмо 1', 'Письмо 2', 'Письмо 3'];
void _delete(int index) {
final removed = _items[index];
setState(() => _items.removeAt(index));
ScaffoldMessenger.of(context).hideCurrentSnackBar();
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Удалено: $removed'), action: SnackBarAction(label: 'Отменить действие', onPressed: () => setState(() => _items.insert(index, removed)))));
}
@override
Widget build(BuildContext context) {
return ListView.builder(itemCount: _items.length, itemBuilder: (context, index) => ListTile(title: Text(_items[index]), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => _delete(index))));
}
}
