import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Карта')), body: const Padding(padding: EdgeInsets.all(16), child: BankCard(number: '4276123456781234', balance: 128450.75)))));
class BankCard extends StatelessWidget {
const BankCard({super.key, required this.number, required this.balance});
final String number;
final double balance;
String get masked => '**** **** **** ${number.substring(number.length - 4)}';
@override
Widget build(BuildContext context) {
return Container(
height: 190,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6750A4), Color(0xFF1E88E5)])),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Text('Баланс', style: TextStyle(color: Colors.white70)),
Text('${balance.toStringAsFixed(2)} ₽', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
Text(masked, style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)),
],
),
);
}
}
