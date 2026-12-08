import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Безопасный setState')), body: const Center(child: DelayedMessage()))));
class DelayedMessage extends StatefulWidget {
const DelayedMessage({super.key});
@override
State<DelayedMessage> createState() => _DelayedMessageState();
}
class _DelayedMessageState extends State<DelayedMessage> {
String _text = 'Ожидание';
Future<void> _load() async {
await Future<void>.delayed(const Duration(seconds: 2));
if (mounted) setState(() => _text = 'Данные получены');
}
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _load, child: const Text('Загрузить')), const SizedBox(width: 12), Text(_text)]);
}
}
