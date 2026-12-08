import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const OverlayDemo()));
class OverlayDemo extends StatefulWidget {
const OverlayDemo({super.key});
@override
State<OverlayDemo> createState() => _OverlayDemoState();
}
class _OverlayDemoState extends State<OverlayDemo> {
bool _loading = false;
Future<void> _send() async {
setState(() => _loading = true);
await Future<void>.delayed(const Duration(seconds: 3));
if (mounted) setState(() => _loading = false);
}
@override
Widget build(BuildContext context) {
return Stack(
children: [
Scaffold(appBar: AppBar(title: const Text('Отправка данных')), body: Center(child: FilledButton(onPressed: _loading ? null : _send, child: const Text('Отправить')))),
if (_loading) const Positioned.fill(child: Stack(children: [ModalBarrier(color: Colors.black54, dismissible: false), Center(child: CircularProgressIndicator())])),
],
);
}
}
