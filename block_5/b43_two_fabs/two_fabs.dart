import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const TwoFabsPage()));
class TwoFabsPage extends StatelessWidget {
const TwoFabsPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Две кнопки')),
body: const Center(child: Text('Две FloatingActionButton справа внизу')),
floatingActionButton: Row(
mainAxisSize: MainAxisSize.min,
children: [
FloatingActionButton(heroTag: 'edit', onPressed: () {}, child: const Icon(Icons.edit)),
const SizedBox(width: 16),
FloatingActionButton(heroTag: 'add', onPressed: () {}, child: const Icon(Icons.add)),
],
),
);
}
}
