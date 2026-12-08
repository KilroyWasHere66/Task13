import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Form.maybeOf')), body: const FormMaybeOfPage())));
class ValidateButton extends StatelessWidget {
const ValidateButton({super.key});
@override
Widget build(BuildContext context) {
return FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(Form.maybeOf(context)?.validate() == true ? 'Форма корректна' : 'Есть ошибки'))), child: const Text('Проверить через Form.maybeOf'));
}
}
class FormMaybeOfPage extends StatelessWidget {
const FormMaybeOfPage({super.key});
String? _required(String? value) => value == null || value.trim().isEmpty ? 'Поле обязательно' : null;
@override
Widget build(BuildContext context) {
return Form(child: ListView(padding: const EdgeInsets.all(16), children: [TextFormField(decoration: const InputDecoration(labelText: 'Имя'), validator: _required), TextFormField(decoration: const InputDecoration(labelText: 'Город'), validator: _required), const SizedBox(height: 12), const ValidateButton()]));
}
}
