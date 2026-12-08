import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('const и build()')), body: const ConstDemo())));
class BuildCounter extends StatelessWidget {
const BuildCounter({super.key, required this.label});
static final Map<String, int> counts = <String, int>{};
final String label;
@override
Widget build(BuildContext context) {
counts[label] = (counts[label] ?? 0) + 1;
return Text('$label: build() вызван ${counts[label]} раз');
}
}
class ConstDemo extends StatefulWidget {
const ConstDemo({super.key});
@override
State<ConstDemo> createState() => _ConstDemoState();
}
class _ConstDemoState extends State<ConstDemo> {
int _tick = 0;
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const BuildCounter(label: 'с const'),
BuildCounter(label: 'без const'),
Text('setState родителя вызван: $_tick раз'),
FilledButton(onPressed: () => setState(() => _tick++), child: const Text('Перерисовать родителя')),
const SizedBox(height: 16),
const Text('Проверка в IDE: включите Flutter Inspector, Track Widget Rebuilds. Виджет без const подсвечивается как пересобранный при каждом нажатии, виджет с const остаётся нетронутым.'),
],
);
}
}
