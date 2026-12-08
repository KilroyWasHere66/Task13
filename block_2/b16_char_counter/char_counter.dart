import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Отзыв')), body: const Padding(padding: EdgeInsets.all(16), child: CharCounterField(limit: 200)))));
class CharCounterField extends StatefulWidget {
const CharCounterField({super.key, required this.limit});
final int limit;
@override
State<CharCounterField> createState() => _CharCounterFieldState();
}
class _CharCounterFieldState extends State<CharCounterField> {
final TextEditingController _controller = TextEditingController();
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
final left = widget.limit - _controller.text.length;
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
TextField(controller: _controller, maxLength: widget.limit, maxLines: 4, onChanged: (_) => setState(() {}), decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Отзыв', counterText: '')),
Text('Осталось $left из ${widget.limit}', style: TextStyle(color: left < 20 ? Colors.red : Colors.grey)),
],
);
}
}
