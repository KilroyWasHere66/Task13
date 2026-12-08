import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Жизненный цикл приложения')), body: const LifecycleDemo())));
class LifecycleDemo extends StatefulWidget {
const LifecycleDemo({super.key});
@override
State<LifecycleDemo> createState() => _LifecycleDemoState();
}
class _LifecycleDemoState extends State<LifecycleDemo> with WidgetsBindingObserver {
final List<String> _events = <String>[];
@override
void initState() {
super.initState();
WidgetsBinding.instance.addObserver(this);
}
@override
void didChangeAppLifecycleState(AppLifecycleState state) {
setState(() => _events.insert(0, '${TimeOfDay.now().format(context)}: ${state.name}'));
}
@override
void dispose() {
WidgetsBinding.instance.removeObserver(this);
super.dispose();
}
@override
Widget build(BuildContext context) {
return ListView(children: [const ListTile(title: Text('Сверните и разверните приложение')), ..._events.map((event) => ListTile(dense: true, title: Text(event)))]);
}
}
