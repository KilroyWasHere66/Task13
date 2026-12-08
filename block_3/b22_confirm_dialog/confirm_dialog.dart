import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Диалог')), body: const ConfirmDemo())));
Future<bool?> showConfirmDialog(BuildContext context) {
return showDialog<bool>(
context: context,
builder: (context) => AlertDialog(
title: const Text('Подтверждение'),
content: const Text('Удалить запись без возможности восстановления?'),
actions: [
TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Удалить')),
],
),
);
}
class ConfirmDemo extends StatefulWidget {
const ConfirmDemo({super.key});
@override
State<ConfirmDemo> createState() => _ConfirmDemoState();
}
class _ConfirmDemoState extends State<ConfirmDemo> {
String _result = 'Ответа ещё нет';
Future<void> _ask() async {
final answer = await showConfirmDialog(context);
if (!mounted) return;
setState(() => _result = 'Ответ: ${answer ?? 'диалог закрыт без выбора'}');
}
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _ask, child: const Text('Удалить')), const SizedBox(height: 12), Text(_result)]));
}
}
