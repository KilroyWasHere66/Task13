import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Прогресс')), body: const Padding(padding: EdgeInsets.all(16), child: Column(children: [PercentBar(value: 0.35), SizedBox(height: 12), PercentBar(value: 0.8)])))));
class PercentBar extends StatelessWidget {
const PercentBar({super.key, required this.value});
final double value;
@override
Widget build(BuildContext context) {
return ClipRRect(
borderRadius: BorderRadius.circular(12),
child: SizedBox(
height: 28,
child: Stack(
fit: StackFit.expand,
children: [
LinearProgressIndicator(value: value, minHeight: 28),
Center(child: Text('${(value * 100).round()}%', style: const TextStyle(fontWeight: FontWeight.bold))),
],
),
),
);
}
}
