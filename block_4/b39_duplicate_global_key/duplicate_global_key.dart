import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Дубли GlobalKey')), body: const DuplicateKeyDemo())));
class Box extends StatelessWidget {
const Box({super.key, required this.label});
final String label;
@override
Widget build(BuildContext context) => Container(width: 100, height: 60, margin: const EdgeInsets.all(8), color: Colors.teal, alignment: Alignment.center, child: Text(label, style: const TextStyle(color: Colors.white)));
}
class DuplicateArea extends StatelessWidget {
const DuplicateArea({super.key, required this.broken});
final bool broken;
static final GlobalKey _shared = GlobalKey();
static final GlobalKey _first = GlobalKey();
static final GlobalKey _second = GlobalKey();
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [Box(key: broken ? _shared : _first, label: 'A'), Box(key: broken ? _shared : _second, label: 'B')]);
}
}
class DuplicateKeyDemo extends StatefulWidget {
const DuplicateKeyDemo({super.key});
@override
State<DuplicateKeyDemo> createState() => _DuplicateKeyDemoState();
}
class _DuplicateKeyDemoState extends State<DuplicateKeyDemo> {
bool _broken = false;
@override
Widget build(BuildContext context) {
return Column(
children: [
SwitchListTile(title: const Text('Один GlobalKey на двух виджетах (ошибка)'), value: _broken, onChanged: (value) => setState(() => _broken = value)),
Center(child: DuplicateArea(broken: _broken)),
const Padding(padding: EdgeInsets.all(16), child: Text('При включённом переключателе Flutter выбрасывает исключение Multiple widgets used the same GlobalKey. Исправление: отдельный GlobalKey для каждого виджета (переключатель выключен).')),
],
);
}
}
