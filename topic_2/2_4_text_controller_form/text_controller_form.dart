import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Форма отзыва')), body: const FeedbackForm())));
class FeedbackForm extends StatefulWidget {
const FeedbackForm({super.key});
@override
State<FeedbackForm> createState() => _FeedbackFormState();
}
class _FeedbackFormState extends State<FeedbackForm> {
late final TextEditingController _controller;
String _sent = '';
@override
void initState() {
super.initState();
_controller = TextEditingController();
}
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Ваш отзыв', border: OutlineInputBorder())),
const SizedBox(height: 12),
FilledButton(onPressed: () => setState(() => _sent = _controller.text), child: const Text('Отправить')),
Text('Отправлено: $_sent'),
],
),
);
}
}
