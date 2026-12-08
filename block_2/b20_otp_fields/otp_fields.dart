import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('SMS-код')), body: const Center(child: OtpFields()))));
class OtpFields extends StatefulWidget {
const OtpFields({super.key});
@override
State<OtpFields> createState() => _OtpFieldsState();
}
class _OtpFieldsState extends State<OtpFields> {
final List<TextEditingController> _controllers = List<TextEditingController>.generate(4, (_) => TextEditingController());
final List<FocusNode> _nodes = List<FocusNode>.generate(4, (_) => FocusNode());
@override
void dispose() {
for (final controller in _controllers) {
controller.dispose();
}
for (final node in _nodes) {
node.dispose();
}
super.dispose();
}
void _onChanged(int index, String value) {
if (value.isNotEmpty && index < 3) _nodes[index + 1].requestFocus();
if (value.isEmpty && index > 0) _nodes[index - 1].requestFocus();
}
@override
Widget build(BuildContext context) {
return Row(
mainAxisSize: MainAxisSize.min,
children: [
for (var i = 0; i < 4; i++)
Container(
width: 56,
margin: const EdgeInsets.all(6),
child: TextField(controller: _controllers[i], focusNode: _nodes[i], textAlign: TextAlign.center, keyboardType: TextInputType.number, maxLength: 1, style: const TextStyle(fontSize: 24), decoration: const InputDecoration(counterText: '', border: OutlineInputBorder()), onChanged: (value) => _onChanged(i, value)),
),
],
);
}
}
