import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Пароль')), body: const Padding(padding: EdgeInsets.all(16), child: PasswordField()))));
class PasswordField extends StatefulWidget {
const PasswordField({super.key});
@override
State<PasswordField> createState() => _PasswordFieldState();
}
class _PasswordFieldState extends State<PasswordField> {
bool _hidden = true;
@override
Widget build(BuildContext context) {
return TextField(
obscureText: _hidden,
decoration: InputDecoration(labelText: 'Пароль', border: const OutlineInputBorder(), suffixIcon: IconButton(icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _hidden = !_hidden))),
);
}
}
