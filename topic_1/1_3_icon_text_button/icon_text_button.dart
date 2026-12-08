import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Кнопка')), body: Center(child: IconTextButton(icon: Icons.send, text: 'Отправить', onPressed: () => debugPrint('нажато'))))));
class IconTextButton extends StatelessWidget {
const IconTextButton({super.key, required this.icon, required this.text, required this.onPressed});
final IconData icon;
final String text;
final VoidCallback onPressed;
@override
Widget build(BuildContext context) => FilledButton.icon(onPressed: onPressed, icon: Icon(icon), label: Text(text));
}
