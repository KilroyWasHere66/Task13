import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Поиск')), body: EmptyState(onReset: () => debugPrint('фильтр сброшен')))));
class EmptyState extends StatelessWidget {
const EmptyState({super.key, required this.onReset});
final VoidCallback onReset;
@override
Widget build(BuildContext context) {
return Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey.shade200), child: const Icon(Icons.search_off, size: 64, color: Colors.grey)),
const SizedBox(height: 16),
const Text('Ничего не найдено', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
const SizedBox(height: 16),
FilledButton(onPressed: onReset, child: const Text('Сбросить фильтр')),
],
),
);
}
}
