import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const CenterDockedPage()));
class CenterDockedPage extends StatelessWidget {
const CenterDockedPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
body: const Center(child: Text('Кнопка стоит в вырезе по центру')),
floatingActionButton: FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
bottomNavigationBar: BottomAppBar(shape: const CircularNotchedRectangle(), notchMargin: 6, child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [IconButton(icon: const Icon(Icons.home), onPressed: () {}), IconButton(icon: const Icon(Icons.person), onPressed: () {})])),
);
}
}
