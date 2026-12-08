import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Статусы')), body: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [OrderStatusBadge(status: OrderStatus.delivered), SizedBox(height: 8), OrderStatusBadge(status: OrderStatus.processing), SizedBox(height: 8), OrderStatusBadge(status: OrderStatus.cancelled)])))));
enum OrderStatus { delivered, processing, cancelled }
class OrderStatusBadge extends StatelessWidget {
const OrderStatusBadge({super.key, required this.status});
final OrderStatus status;
@override
Widget build(BuildContext context) {
final color = switch (status) {
OrderStatus.delivered => Colors.green,
OrderStatus.processing => Colors.amber,
OrderStatus.cancelled => Colors.red,
};
final label = switch (status) {
OrderStatus.delivered => 'Доставлен',
OrderStatus.processing => 'В обработке',
OrderStatus.cancelled => 'Отменён',
};
return Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12), border: Border.all(color: color)), child: Text(label, style: TextStyle(color: color.shade800, fontWeight: FontWeight.bold)));
}
}
