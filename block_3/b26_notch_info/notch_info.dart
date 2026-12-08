import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Вырез экрана')), body: const NotchInfo())));
class NotchInfo extends StatelessWidget {
const NotchInfo({super.key});
@override
Widget build(BuildContext context) {
final top = MediaQuery.paddingOf(context).top;
return Center(child: Text('Верхний отступ статус-бара: $top'));
}
}
