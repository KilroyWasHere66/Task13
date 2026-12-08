import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const SafeAreaPage()));
class SafeAreaPage extends StatelessWidget {
const SafeAreaPage({super.key});
@override
Widget build(BuildContext context) {
final padding = MediaQuery.paddingOf(context);
return Scaffold(
body: SafeArea(
child: Container(
color: Colors.amber.shade100,
width: double.infinity,
padding: const EdgeInsets.all(16),
child: Text('SafeArea отодвигает содержимое от системных областей: выреза камеры, статус-бара и индикатора жестов, чтобы текст и кнопки не оказались под ними.\nОтступы устройства: верх ${padding.top}, низ ${padding.bottom}, лево ${padding.left}, право ${padding.right}'),
),
),
);
}
}
