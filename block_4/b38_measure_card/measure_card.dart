import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Размер карточки')), body: const MeasureCard())));
class MeasureCard extends StatefulWidget {
const MeasureCard({super.key});
@override
State<MeasureCard> createState() => _MeasureCardState();
}
class _MeasureCardState extends State<MeasureCard> {
final GlobalKey _cardKey = GlobalKey();
String _size = 'Размер ещё не измерен';
@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
}
void _measure() {
final size = _cardKey.currentContext?.size;
if (size == null) return;
final ratio = MediaQuery.devicePixelRatioOf(context);
setState(() => _size = 'Высота ${size.height.toStringAsFixed(1)} dp, ширина ${size.width.toStringAsFixed(1)} dp\nВ пикселях: ${(size.height * ratio).round()} x ${(size.width * ratio).round()}');
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: Column(children: [Card(key: _cardKey, child: const Padding(padding: EdgeInsets.all(24), child: Text('Карточка с текстом\nв несколько строк\nдля измерения высоты'))), const SizedBox(height: 16), Text(_size), FilledButton(onPressed: _measure, child: const Text('Измерить ещё раз'))]));
}
}
