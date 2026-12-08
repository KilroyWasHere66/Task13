import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Аккордеон')), body: const Padding(padding: EdgeInsets.all(16), child: Accordion(title: 'Условия доставки', text: 'Доставка по городу занимает до двух дней. Самовывоз доступен бесплатно из любого пункта выдачи.')))));
class Accordion extends StatefulWidget {
const Accordion({super.key, required this.title, required this.text});
final String title;
final String text;
@override
State<Accordion> createState() => _AccordionState();
}
class _AccordionState extends State<Accordion> {
bool _open = false;
@override
Widget build(BuildContext context) {
return Card(
child: Column(
children: [
ListTile(title: Text(widget.title), trailing: AnimatedRotation(turns: _open ? 0.5 : 0, duration: const Duration(milliseconds: 250), child: const Icon(Icons.expand_more)), onTap: () => setState(() => _open = !_open)),
AnimatedSize(duration: const Duration(milliseconds: 250), curve: Curves.easeInOut, child: _open ? Padding(padding: const EdgeInsets.all(16), child: Text(widget.text)) : const SizedBox(width: double.infinity)),
],
),
);
}
}
