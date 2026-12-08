import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Видеоплеер')), body: const PlayerMoveDemo())));
class FakePlayer extends StatefulWidget {
const FakePlayer({super.key, required this.size});
final double size;
@override
State<FakePlayer> createState() => _FakePlayerState();
}
class _FakePlayerState extends State<FakePlayer> {
Timer? _timer;
int _seconds = 0;
@override
void initState() {
super.initState();
_timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => _seconds++));
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Container(width: widget.size * 1.6, height: widget.size, color: Colors.black87, alignment: Alignment.center, child: Text('Воспроизведение: $_seconds с', style: const TextStyle(color: Colors.white)));
}
}
class PlayerMoveDemo extends StatefulWidget {
const PlayerMoveDemo({super.key});
@override
State<PlayerMoveDemo> createState() => _PlayerMoveDemoState();
}
class _PlayerMoveDemoState extends State<PlayerMoveDemo> {
final GlobalKey _playerKey = GlobalKey();
bool _full = true;
@override
Widget build(BuildContext context) {
final width = MediaQuery.sizeOf(context).width;
final player = FakePlayer(key: _playerKey, size: _full ? width / 1.6 : 90);
return Stack(
children: [
if (_full) Align(alignment: Alignment.topCenter, child: player),
if (!_full) Positioned(right: 16, bottom: 80, child: player),
Positioned(left: 16, bottom: 16, child: FilledButton(onPressed: () => setState(() => _full = !_full), child: Text(_full ? 'В плавающее окно' : 'На весь экран'))),
],
);
}
}
