import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Цвет темы')), body: const ThemeColorBox())));
class ThemeColorBox extends StatelessWidget {
const ThemeColorBox({super.key});
@override
Widget build(BuildContext context) {
final scheme = Theme.of(context).colorScheme;
return Center(child: Container(width: 200, height: 100, color: scheme.primary, alignment: Alignment.center, child: Text('primary', style: TextStyle(color: scheme.onPrimary))));
}
}
