import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const BankHomePage()));
class Operation {
const Operation(this.title, this.amount, this.icon);
final String title;
final double amount;
final IconData icon;
}
class BankCard extends StatelessWidget {
const BankCard({super.key, required this.number, required this.balance});
final String number;
final double balance;
@override
Widget build(BuildContext context) {
return Container(
margin: const EdgeInsets.symmetric(horizontal: 8),
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6750A4), Color(0xFF1E88E5)])),
child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Баланс', style: TextStyle(color: Colors.white70)), Text('${balance.toStringAsFixed(2)} ₽', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)), Text('**** ${number.substring(number.length - 4)}', style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2))]),
);
}
}
class CardsCarousel extends StatelessWidget {
const CardsCarousel({super.key});
@override
Widget build(BuildContext context) {
return SizedBox(height: 180, child: PageView(controller: PageController(viewportFraction: 0.9), children: const [BankCard(number: '4276123456781234', balance: 128450.75), BankCard(number: '5536987654325678', balance: 9320.10)]));
}
}
class QuickActions extends StatelessWidget {
const QuickActions({super.key});
@override
Widget build(BuildContext context) {
const actions = <(IconData, String)>[(Icons.swap_horiz, 'Перевод'), (Icons.phone_android, 'Телефон'), (Icons.receipt_long, 'Платежи'), (Icons.qr_code_scanner, 'QR-код')];
return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [for (final action in actions) Column(children: [CircleAvatar(radius: 28, child: Icon(action.$1)), const SizedBox(height: 4), Text(action.$2, style: const TextStyle(fontSize: 12))])]);
}
}
class OperationTile extends StatelessWidget {
const OperationTile({super.key, required this.operation});
final Operation operation;
@override
Widget build(BuildContext context) {
final income = operation.amount > 0;
return Dismissible(
key: ValueKey(operation.title),
direction: DismissDirection.startToEnd,
background: Container(color: Colors.green, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 16), child: const Row(children: [Icon(Icons.replay, color: Colors.white), SizedBox(width: 8), Text('Повторить платёж', style: TextStyle(color: Colors.white))])),
confirmDismiss: (direction) async {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Платёж «${operation.title}» повторён')));
return false;
},
child: ListTile(leading: CircleAvatar(child: Icon(operation.icon)), title: Text(operation.title), trailing: Text('${income ? '+' : ''}${operation.amount.toStringAsFixed(2)} ₽', style: TextStyle(color: income ? Colors.green : Colors.black, fontWeight: FontWeight.bold))),
);
}
}
class OperationsList extends StatelessWidget {
const OperationsList({super.key});
static const List<Operation> items = [Operation('Пятёрочка', -1240.50, Icons.shopping_cart), Operation('Зарплата', 85000, Icons.work), Operation('Яндекс Go', -320, Icons.local_taxi), Operation('Кофейня', -250, Icons.coffee), Operation('Возврат за покупку', 1990, Icons.undo)];
@override
Widget build(BuildContext context) => Column(children: [for (final item in items) OperationTile(operation: item)]);
}
class NotificationButton extends StatelessWidget {
const NotificationButton({super.key, required this.count});
final int count;
@override
Widget build(BuildContext context) => IconButton(onPressed: () {}, icon: Badge.count(count: count, child: const Icon(Icons.notifications)));
}
class BankHomePage extends StatefulWidget {
const BankHomePage({super.key});
@override
State<BankHomePage> createState() => _BankHomePageState();
}
class _BankHomePageState extends State<BankHomePage> {
int _tab = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Мой банк'),
foregroundColor: Colors.white,
flexibleSpace: Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6750A4), Color(0xFF1E88E5)]))),
actions: const [NotificationButton(count: 3)],
),
body: ListView(
padding: const EdgeInsets.symmetric(vertical: 16),
children: const [CardsCarousel(), SizedBox(height: 24), QuickActions(), SizedBox(height: 24), Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Последние операции', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))), OperationsList()],
),
bottomNavigationBar: NavigationBar(selectedIndex: _tab, onDestinationSelected: (value) => setState(() => _tab = value), destinations: const [NavigationDestination(icon: Icon(Icons.home), label: 'Главная'), NavigationDestination(icon: Icon(Icons.history), label: 'История'), NavigationDestination(icon: Icon(Icons.person), label: 'Профиль')]),
);
}
}
