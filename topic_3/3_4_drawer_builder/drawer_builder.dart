import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const DrawerBuilderPage()));
class DrawerBuilderPage extends StatelessWidget {
const DrawerBuilderPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
drawer: const Drawer(child: Center(child: Text('Боковое меню'))),
body: Builder(builder: (inner) => Center(child: FilledButton(onPressed: () => Scaffold.of(inner).openDrawer(), child: const Text('Открыть Drawer')))),
);
}
}
