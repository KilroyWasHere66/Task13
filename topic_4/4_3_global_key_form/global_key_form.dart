import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('GlobalKey формы')), body: const EmailFormPage())));
class EmailFormPage extends StatefulWidget {
const EmailFormPage({super.key});
@override
State<EmailFormPage> createState() => _EmailFormPageState();
}
class _EmailFormPageState extends State<EmailFormPage> {
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
@override
Widget build(BuildContext context) {
return Form(
key: _formKey,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
TextFormField(decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()), validator: (value) => value == null || !value.contains('@') ? 'Некорректный email' : null),
const SizedBox(height: 12),
FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_formKey.currentState!.validate() ? 'Форма корректна' : 'Есть ошибки'))), child: const Text('Проверить')),
],
),
);
}
}
