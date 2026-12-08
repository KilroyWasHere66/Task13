import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Адаптивный шрифт')), body: const ResponsiveTitle())));
class ResponsiveTitle extends StatelessWidget {
const ResponsiveTitle({super.key});
@override
Widget build(BuildContext context) {
final width = MediaQuery.sizeOf(context).width;
return Center(child: Text('Заголовок ${(width * 0.05).toStringAsFixed(1)}', style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.bold)));
}
}
