import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Характеристики')), body: ListView(children: const [SpecTile(icon: Icons.memory, title: 'Процессор', value: '8 ядер'), SpecTile(icon: Icons.battery_full, title: 'Аккумулятор', value: '5000 мА·ч'), SpecTile(icon: Icons.scale, title: 'Вес', value: '190 г')]))));
class SpecTile extends StatelessWidget {
const SpecTile({super.key, required this.icon, required this.title, required this.value});
final IconData icon;
final String title;
final String value;
@override
Widget build(BuildContext context) {
return ListTile(leading: Icon(icon), title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)));
}
}
