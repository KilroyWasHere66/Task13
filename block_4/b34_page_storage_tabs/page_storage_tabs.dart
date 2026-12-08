import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const PageStorageTabs()));
class PageStorageTabs extends StatefulWidget {
const PageStorageTabs({super.key});
@override
State<PageStorageTabs> createState() => _PageStorageTabsState();
}
class _PageStorageTabsState extends State<PageStorageTabs> {
int _index = 0;
@override
Widget build(BuildContext context) {
final pages = <Widget>[
ListView.builder(key: const PageStorageKey<String>('catalog_scroll'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Товар №$i'))),
ListView.builder(key: const PageStorageKey<String>('news_scroll'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Новость №$i'))),
];
return Scaffold(
appBar: AppBar(title: const Text('PageStorageKey')),
body: pages[_index],
bottomNavigationBar: NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.list), label: 'Каталог'), NavigationDestination(icon: Icon(Icons.newspaper), label: 'Новости')]),
);
}
}
