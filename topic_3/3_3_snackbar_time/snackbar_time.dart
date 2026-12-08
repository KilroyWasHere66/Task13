import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('SnackBar')), body: const SnackTimeButton())));
class SnackTimeButton extends StatelessWidget {
const SnackTimeButton({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Нажато в ${TimeOfDay.now().format(context)}'))), child: const Text('Показать SnackBar')));
}
}
