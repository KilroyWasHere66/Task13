import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const AnimatedDrawerPage()));
class AnimatedDrawerPage extends StatefulWidget {
const AnimatedDrawerPage({super.key});
@override
State<AnimatedDrawerPage> createState() => _AnimatedDrawerPageState();
}
class _AnimatedDrawerPageState extends State<AnimatedDrawerPage> {
bool _expanded = false;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Меню профиля')),
drawer: Drawer(
child: ListView(
children: [
Container(
height: 180,
color: Theme.of(context).colorScheme.primaryContainer,
alignment: Alignment.center,
child: AnimatedContainer(duration: const Duration(milliseconds: 300), width: _expanded ? 36 : 96, height: _expanded ? 36 : 96, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.teal), child: Icon(Icons.person, size: _expanded ? 20 : 56, color: Colors.white)),
),
ExpansionTile(title: const Text('Подменю'), onExpansionChanged: (value) => setState(() => _expanded = value), children: const [ListTile(title: Text('Пункт 1')), ListTile(title: Text('Пункт 2'))]),
const ListTile(leading: Icon(Icons.settings), title: Text('Настройки')),
],
),
),
body: const Center(child: Text('Откройте меню и раскройте подменю')),
);
}
}
