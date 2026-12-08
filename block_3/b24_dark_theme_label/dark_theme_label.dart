import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Тёмная тема')), body: const DarkThemeLabel())));
class DarkThemeLabel extends StatelessWidget {
const DarkThemeLabel({super.key});
@override
Widget build(BuildContext context) {
final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
return Center(child: Text(dark ? 'Активна темная тема' : 'Активна светлая тема', style: const TextStyle(fontSize: 24)));
}
}
