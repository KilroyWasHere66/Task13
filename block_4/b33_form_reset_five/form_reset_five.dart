import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Сброс формы')), body: const FormResetFive())));
class FormResetFive extends StatefulWidget {
const FormResetFive({super.key});
@override
State<FormResetFive> createState() => _FormResetFiveState();
}
class _FormResetFiveState extends State<FormResetFive> {
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
static const List<String> _labels = <String>['Имя', 'Фамилия', 'Город', 'Телефон', 'Комментарий'];
@override
Widget build(BuildContext context) {
return Form(
key: _formKey,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
for (final label in _labels) TextFormField(decoration: InputDecoration(labelText: label)),
const SizedBox(height: 16),
FilledButton(onPressed: () => _formKey.currentState!.reset(), child: const Text('Очистить все поля')),
],
),
);
}
}
