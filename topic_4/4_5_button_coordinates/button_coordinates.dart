import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Координаты')), body: const CoordinatesPage())));
class CoordinatesPage extends StatefulWidget {
const CoordinatesPage({super.key});
@override
State<CoordinatesPage> createState() => _CoordinatesPageState();
}
class _CoordinatesPageState extends State<CoordinatesPage> {
final GlobalKey _buttonKey = GlobalKey();
String _text = 'Нажмите кнопку';
void _measure() {
final box = _buttonKey.currentContext?.findRenderObject() as RenderBox?;
if (box == null) return;
final offset = box.localToGlobal(Offset.zero);
final ratio = MediaQuery.devicePixelRatioOf(context);
setState(() => _text = 'Логические: X=${offset.dx.round()}, Y=${offset.dy.round()}, размер ${box.size.width.round()}x${box.size.height.round()}\nФизические пиксели: X=${(offset.dx * ratio).round()}, Y=${(offset.dy * ratio).round()}');
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: Column(children: [const SizedBox(height: 80), ElevatedButton(key: _buttonKey, onPressed: _measure, child: const Text('Вычислить координаты')), const SizedBox(height: 16), Text(_text)]));
}
}
