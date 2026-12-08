import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Выбор цвета')), body: const ColorPickerDemo())));
Future<Color?> pickColor(BuildContext context) {
return showDialog<Color>(
context: context,
builder: (context) => SimpleDialog(
title: const Text('Выберите цвет'),
children: [
Wrap(
spacing: 12,
runSpacing: 12,
children: [for (final color in [Colors.red, Colors.green, Colors.blue, Colors.orange, Colors.purple]) GestureDetector(onTap: () => Navigator.of(context).pop(color), child: CircleAvatar(backgroundColor: color, radius: 24))],
),
],
),
);
}
class ColorPickerDemo extends StatefulWidget {
const ColorPickerDemo({super.key});
@override
State<ColorPickerDemo> createState() => _ColorPickerDemoState();
}
class _ColorPickerDemoState extends State<ColorPickerDemo> {
Color _color = Colors.grey;
Future<void> _choose() async {
final picked = await pickColor(context);
if (picked != null && mounted) setState(() => _color = picked);
}
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Container(width: 120, height: 120, color: _color), const SizedBox(height: 16), FilledButton(onPressed: _choose, child: const Text('Выбрать цвет'))]));
}
}
