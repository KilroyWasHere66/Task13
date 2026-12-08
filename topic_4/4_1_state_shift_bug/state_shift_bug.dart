import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Баг без Key')), body: const ShiftBugPage())));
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
class ShiftBugPage extends StatefulWidget {
const ShiftBugPage({super.key});
@override
State<ShiftBugPage> createState() => _ShiftBugPageState();
}
class _ShiftBugPageState extends State<ShiftBugPage> {
List<String> _labels = ['A', 'B'];
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(children: [for (final label in _labels) ColorTile(label: label)]),
FilledButton(onPressed: () => setState(() => _labels = _labels.reversed.toList()), child: const Text('Поменять местами')),
const Text('Буквы меняются местами, а цвета остаются на старых позициях: без Key Flutter сопоставляет элементы по типу и порядку, поэтому State не перемещается.'),
],
),
);
}
}
