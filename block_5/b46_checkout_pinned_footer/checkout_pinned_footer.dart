import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const CheckoutPage()));
class CheckoutPage extends StatelessWidget {
const CheckoutPage({super.key});
@override
Widget build(BuildContext context) {
final prices = List<int>.generate(20, (i) => 200 + i * 50);
final total = prices.fold<int>(0, (sum, price) => sum + price);
return Scaffold(
appBar: AppBar(title: const Text('Оформление заказа')),
body: ListView.separated(itemCount: prices.length, separatorBuilder: (context, index) => const Divider(height: 1), itemBuilder: (context, index) => ListTile(leading: const Icon(Icons.shopping_bag), title: Text('Товар ${index + 1}'), trailing: Text('${prices[index]} ₽'))),
bottomNavigationBar: SafeArea(
child: Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black26)]),
child: Row(
children: [
Expanded(child: Text('Итого: $total ₽', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
FilledButton(onPressed: () {}, child: const Text('Оплатить')),
],
),
),
),
);
}
}
