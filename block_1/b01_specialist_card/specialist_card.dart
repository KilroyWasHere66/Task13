import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Визитка')), body: const Padding(padding: EdgeInsets.all(16), child: SpecialistCard(name: 'Анна Смирнова', position: 'Flutter-разработчик')))));
class SpecialistCard extends StatelessWidget {
const SpecialistCard({super.key, required this.name, required this.position, this.onContact});
final String name;
final String position;
final VoidCallback? onContact;
@override
Widget build(BuildContext context) {
final initials = name.split(' ').map((part) => part[0]).take(2).join();
return Card(
child: Padding(
padding: const EdgeInsets.all(16),
child: Row(
children: [
CircleAvatar(radius: 32, child: Text(initials, style: const TextStyle(fontSize: 22))),
const SizedBox(width: 16),
Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Chip(label: Text(position))])),
FilledButton.icon(onPressed: onContact ?? () {}, icon: const Icon(Icons.chat), label: const Text('Связаться')),
],
),
),
);
}
}
