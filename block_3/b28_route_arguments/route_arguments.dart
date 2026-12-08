import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Аргументы маршрута')), body: const RouteStart())));
class RouteStart extends StatelessWidget {
const RouteStart({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(settings: const RouteSettings(name: '/details', arguments: {'id': 42, 'title': 'Наушники'}), builder: (_) => const DetailsScreen())), child: const Text('Открыть товар')));
}
}
class DetailsScreen extends StatelessWidget {
const DetailsScreen({super.key});
@override
Widget build(BuildContext context) {
final args = ModalRoute.of(context)!.settings.arguments! as Map<String, dynamic>;
return Scaffold(appBar: AppBar(title: Text('${args['title']}')), body: Center(child: Text('Идентификатор: ${args['id']}', style: const TextStyle(fontSize: 24))));
}
}
