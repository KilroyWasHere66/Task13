import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Телефон')), body: const PhoneField())));
String formatPhone(String input) {
var digits = input.replaceAll(RegExp(r'\D'), '');
if (digits.startsWith('7') || digits.startsWith('8')) digits = digits.substring(1);
if (digits.length > 10) digits = digits.substring(0, 10);
final buffer = StringBuffer('+7');
if (digits.isNotEmpty) buffer.write(' (${digits.substring(0, min(3, digits.length))}');
if (digits.length >= 3) buffer.write(')');
if (digits.length > 3) buffer.write(' ${digits.substring(3, min(6, digits.length))}');
if (digits.length > 6) buffer.write('-${digits.substring(6, min(8, digits.length))}');
if (digits.length > 8) buffer.write('-${digits.substring(8)}');
return buffer.toString();
}
class PhoneField extends StatefulWidget {
const PhoneField({super.key});
@override
State<PhoneField> createState() => _PhoneFieldState();
}
class _PhoneFieldState extends State<PhoneField> {
final TextEditingController _controller = TextEditingController();
void _onChanged() {
final formatted = formatPhone(_controller.text);
if (formatted != _controller.text) {
_controller.value = TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: formatted.length));
}
}
@override
void initState() {
super.initState();
_controller.addListener(_onChanged);
}
@override
void dispose() {
_controller.removeListener(_onChanged);
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: TextField(controller: _controller, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Телефон', hintText: '+7 (999) 123-45-67', border: OutlineInputBorder())));
}
}
