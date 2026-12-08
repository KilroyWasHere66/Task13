import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Калькулятор')), body: const CalculatorLauncher())));
class Calculator extends StatefulWidget {
const Calculator({super.key});
@override
State<Calculator> createState() => _CalculatorState();
}
class _CalculatorState extends State<Calculator> {
int _sum = 0;
@override
Widget build(BuildContext context) {
return Column(mainAxisSize: MainAxisSize.min, children: [Text('Сумма: $_sum', style: const TextStyle(fontSize: 32)), FilledButton(onPressed: () => setState(() => _sum += 10), child: const Text('+10'))]);
}
}
class CalculatorLauncher extends StatelessWidget {
const CalculatorLauncher({super.key});
@override
Widget build(BuildContext context) {
return Center(
child: FilledButton(
onPressed: () {
Key key = UniqueKey();
showModalBottomSheet<void>(
context: context,
builder: (context) => StatefulBuilder(
builder: (context, setSheetState) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Calculator(key: key), const SizedBox(height: 12), OutlinedButton(onPressed: () => setSheetState(() => key = UniqueKey()), child: const Text('Сбросить калькулятор'))])),
),
);
},
child: const Text('Открыть калькулятор'),
),
);
}
}
