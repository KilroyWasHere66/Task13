import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const NestedNavigatorPage()));
class NestedNavigatorPage extends StatefulWidget {
const NestedNavigatorPage({super.key});
@override
State<NestedNavigatorPage> createState() => _NestedNavigatorPageState();
}
class _NestedNavigatorPageState extends State<NestedNavigatorPage> {
int _index = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
body: IndexedStack(index: _index, children: [Navigator(onGenerateRoute: (settings) => MaterialPageRoute<void>(builder: (_) => const CatalogRoot())), const Center(child: Text('Профиль'))]),
bottomNavigationBar: NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.store), label: 'Каталог'), NavigationDestination(icon: Icon(Icons.person), label: 'Профиль')]),
);
}
}
class CatalogRoot extends StatelessWidget {
const CatalogRoot({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Каталог')),
body: ListView(children: [for (var i = 1; i <= 5; i++) ListTile(title: Text('Товар $i'), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: AppBar(title: Text('Товар $i')), body: Center(child: Text('Карточка товара $i'))))))]),
);
}
}
