import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('BottomSheet')), body: const BottomSheetPage())));
class BottomSheetPage extends StatelessWidget {
const BottomSheetPage({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => showModalBottomSheet<void>(context: context, builder: (_) => const SizedBox(height: 220, child: Center(child: Text('Нижний лист действий')))), child: const Text('Открыть BottomSheet')));
}
}
