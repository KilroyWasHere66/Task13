import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('reset() формы')), body: const FormResetPage())));
class ResetButton extends StatelessWidget {
const ResetButton({super.key});
@override
Widget build(BuildContext context) => OutlinedButton(onPressed: () => Form.maybeOf(context)?.reset(), child: const Text('Сбросить форму'));
}
class FormResetPage extends StatelessWidget {
const FormResetPage({super.key});
@override
Widget build(BuildContext context) {
return Form(child: ListView(padding: const EdgeInsets.all(16), children: [TextFormField(decoration: const InputDecoration(labelText: 'Имя')), TextFormField(decoration: const InputDecoration(labelText: 'Город')), const SizedBox(height: 12), const ResetButton()]));
}
}
