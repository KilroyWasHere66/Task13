import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Удаление свайпом')), body: const DismissibleCards())));
class DismissibleCards extends StatefulWidget {
const DismissibleCards({super.key});
@override
State<DismissibleCards> createState() => _DismissibleCardsState();
}
class _DismissibleCardsState extends State<DismissibleCards> {
final List<int> _ids = <int>[1, 2, 3, 4, 5];
@override
Widget build(BuildContext context) {
return ListView(
children: [
for (final id in _ids)
Dismissible(
key: ValueKey(id),
direction: DismissDirection.endToStart,
background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 16), child: const Icon(Icons.delete, color: Colors.white)),
onDismissed: (_) => setState(() => _ids.remove(id)),
child: Card(child: ListTile(title: Text('Карточка $id'))),
),
],
);
}
}
