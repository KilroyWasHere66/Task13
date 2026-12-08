import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('UniqueKey')), body: const UniqueKeyPage())));
class StopwatchWidget extends StatefulWidget {
const StopwatchWidget({super.key});
@override
State<StopwatchWidget> createState() => _StopwatchWidgetState();
}
class _StopwatchWidgetState extends State<StopwatchWidget> {
Timer? _timer;
int _ticks = 0;
void _start() {
if (_timer != null) return;
_timer = Timer.periodic(const Duration(milliseconds: 100), (_) => setState(() => _ticks++));
}
void _pause() {
_timer?.cancel();
_timer = null;
}
void _reset() {
_pause();
setState(() => _ticks = 0);
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
final minutes = (_ticks ~/ 600).toString().padLeft(2, '0');
final seconds = ((_ticks ~/ 10) % 60).toString().padLeft(2, '0');
return Column(
mainAxisSize: MainAxisSize.min,
children: [
Text('$minutes:$seconds.${_ticks % 10}', style: const TextStyle(fontSize: 48, fontFeatures: [FontFeature.tabularFigures()])),
const SizedBox(height: 12),
Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _start, child: const Text('Старт')), const SizedBox(width: 8), OutlinedButton(onPressed: _pause, child: const Text('Пауза')), const SizedBox(width: 8), TextButton(onPressed: _reset, child: const Text('Сброс'))]),
],
);
}
}
class UniqueKeyPage extends StatefulWidget {
const UniqueKeyPage({super.key});
@override
State<UniqueKeyPage> createState() => _UniqueKeyPageState();
}
class _UniqueKeyPageState extends State<UniqueKeyPage> {
Key _key = UniqueKey();
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [StopwatchWidget(key: _key), const SizedBox(height: 16), OutlinedButton(onPressed: () => setState(() => _key = UniqueKey()), child: const Text('Перезапустить с нуля (новый UniqueKey)'))]));
}
}
