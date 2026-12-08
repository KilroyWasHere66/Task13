import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('AnimatedSwitcher')), body: const SwitcherDemo())));
class SwitcherDemo extends StatefulWidget {
const SwitcherDemo({super.key});
@override
State<SwitcherDemo> createState() => _SwitcherDemoState();
}
class _SwitcherDemoState extends State<SwitcherDemo> {
bool _on = false;
@override
Widget build(BuildContext context) {
return Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
AnimatedSwitcher(
duration: const Duration(milliseconds: 400),
transitionBuilder: (child, animation) => RotationTransition(turns: animation, child: ScaleTransition(scale: animation, child: child)),
child: Icon(_on ? Icons.wb_sunny : Icons.nightlight_round, key: ValueKey<bool>(_on), size: 80),
),
const SizedBox(height: 16),
FilledButton(onPressed: () => setState(() => _on = !_on), child: const Text('Сменить иконку')),
],
),
);
}
}
