import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const PlayerShell()));
class PlayerBar extends StatelessWidget {
const PlayerBar({super.key});
@override
Widget build(BuildContext context) {
return Material(
elevation: 8,
color: Theme.of(context).colorScheme.surfaceContainerHigh,
child: SizedBox(height: 64, child: Row(children: [const SizedBox(width: 16), const Icon(Icons.album, size: 36), const SizedBox(width: 12), const Expanded(child: Text('Исполнитель — Трек')), IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous)), IconButton(onPressed: () {}, icon: const Icon(Icons.pause)), IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next))])),
);
}
}
class PlayerShell extends StatefulWidget {
const PlayerShell({super.key});
@override
State<PlayerShell> createState() => _PlayerShellState();
}
class _PlayerShellState extends State<PlayerShell> {
int _index = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Плеер')),
body: ListView.builder(itemCount: 30, itemBuilder: (context, i) => ListTile(title: Text('Трек ${i + 1}'))),
bottomNavigationBar: Column(
mainAxisSize: MainAxisSize.min,
children: [
const PlayerBar(),
NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.library_music), label: 'Медиатека'), NavigationDestination(icon: Icon(Icons.search), label: 'Поиск')]),
],
),
);
}
}
