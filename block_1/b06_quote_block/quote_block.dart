import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Цитата')), body: const Padding(padding: EdgeInsets.all(16), child: QuoteBlock(text: 'Простота — высшая степень совершенства.', color: Colors.teal)))));
class QuoteBlock extends StatelessWidget {
const QuoteBlock({super.key, required this.text, required this.color});
final String text;
final Color color;
@override
Widget build(BuildContext context) {
return IntrinsicHeight(
child: Row(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Container(width: 4, color: color),
const SizedBox(width: 12),
Expanded(child: Text(text, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 18))),
],
),
);
}
}
