import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Сетевой статус')), body: const NetworkDemo())));
class NetworkStatusBadge extends StatelessWidget {
const NetworkStatusBadge({super.key, required this.online});
final bool online;
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [Icon(online ? Icons.wifi : Icons.wifi_off, color: online ? Colors.green : Colors.red), const SizedBox(width: 8), Text(online ? 'Онлайн' : 'Офлайн')]);
}
}
class NetworkDemo extends StatefulWidget {
const NetworkDemo({super.key});
@override
State<NetworkDemo> createState() => _NetworkDemoState();
}
class _NetworkDemoState extends State<NetworkDemo> {
bool _online = true;
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [NetworkStatusBadge(online: _online), Switch(value: _online, onChanged: (value) => setState(() => _online = value))]));
}
}
