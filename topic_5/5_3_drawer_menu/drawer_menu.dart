import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const DrawerPage()));
class DrawerPage extends StatelessWidget {
const DrawerPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Drawer')),
drawer: Drawer(child: ListView(children: const [UserAccountsDrawerHeader(accountName: Text('Иван Иванов'), accountEmail: Text('ivan@example.com')), ListTile(leading: Icon(Icons.home), title: Text('Главная')), ListTile(leading: Icon(Icons.book), title: Text('Мои курсы')), ListTile(leading: Icon(Icons.settings), title: Text('Настройки'))])),
body: const Center(child: Text('Потяните от левого края или нажмите на иконку меню')),
);
}
}
