import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('ValueKey')), body: const ValueKeyPage())));
class ColorTile extends StatefulWidget {
const ColorTile({super.key, required this.label});
final String label;
@override
State<ColorTile> createState() => _ColorTileState();
}
class _ColorTileState extends State<ColorTile> {
final Color _color = Colors.primaries[Random().nextInt(Colors.primaries.length)];
@override
Widget build(BuildContext context) {
return Container(width: 90, height: 90, margin: const EdgeInsets.all(4), color: _color, alignment: Alignment.center, child: Text(widget.label, style: const TextStyle(color: Colors.white, fontSize: 28)));
}
}
class ValueKeyPage extends StatefulWidget {
const ValueKeyPage({super.key});
@override
State<ValueKeyPage> createState() => _ValueKeyPageState();
}
class _ValueKeyPageState extends State<ValueKeyPage> {
List<String> _labels = ['A', 'B'];
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(children: [for (final label in _labels) ColorTile(key: ValueKey(label), label: label)]),
FilledButton(onPressed: () => setState(() => _labels = _labels.reversed.toList()), child: const Text('Поменять местами')),
const Text('С ValueKey цвета перемещаются вместе с плитками.'),
],
),
);
}
}
