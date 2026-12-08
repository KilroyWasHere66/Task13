import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Утечка таймера')), body: const LeakPage())));
class LeakStats {
static int active = 0;
}
class LeakyTimerWidget extends StatefulWidget {
const LeakyTimerWidget({super.key, required this.fixed});
final bool fixed;
@override
State<LeakyTimerWidget> createState() => _LeakyTimerWidgetState();
}
class _LeakyTimerWidgetState extends State<LeakyTimerWidget> {
Timer? _timer;
int _ticks = 0;
@override
void initState() {
super.initState();
LeakStats.active++;
_timer = Timer.periodic(const Duration(seconds: 1), (_) {
_ticks++;
if (mounted) setState(() {});
});
}
@override
void dispose() {
if (widget.fixed) {
_timer?.cancel();
LeakStats.active--;
}
super.dispose();
}
@override
Widget build(BuildContext context) => Text('Тиков: $_ticks');
}
class LeakPage extends StatefulWidget {
const LeakPage({super.key});
@override
State<LeakPage> createState() => _LeakPageState();
}
class _LeakPageState extends State<LeakPage> {
bool _open = false;
bool _fixed = false;
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
SwitchListTile(title: const Text('Отменять таймер в dispose()'), value: _fixed, onChanged: (value) => setState(() => _fixed = value)),
FilledButton(onPressed: () => setState(() => _open = !_open), child: Text(_open ? 'Закрыть экран' : 'Открыть экран')),
Text('Активных таймеров: ${LeakStats.active}. Откройте и закройте экран 10 раз при выключенном переключателе: счётчик вырастет до 10.'),
const Text('В DevTools (Memory) число живых экземпляров состояния растёт при каждом открытии, потому что таймер удерживает State.'),
if (_open) LeakyTimerWidget(fixed: _fixed),
],
);
}
}
