import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Свои вкладки')), body: const CustomTabs())));
class CustomTabs extends StatefulWidget {
const CustomTabs({super.key});
@override
State<CustomTabs> createState() => _CustomTabsState();
}
class _CustomTabsState extends State<CustomTabs> {
static const List<String> _titles = <String>['Описание', 'Отзывы', 'Доставка'];
int _index = 0;
@override
Widget build(BuildContext context) {
final color = Theme.of(context).colorScheme.primary;
return Column(
children: [
Row(
children: [
for (var i = 0; i < _titles.length; i++)
Expanded(
child: InkWell(
onTap: () => setState(() => _index = i),
child: AnimatedContainer(
duration: const Duration(milliseconds: 200),
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(border: Border(bottom: BorderSide(color: _index == i ? color : Colors.transparent, width: 3))),
child: Text(_titles[i], textAlign: TextAlign.center, style: TextStyle(fontWeight: _index == i ? FontWeight.bold : FontWeight.normal, color: _index == i ? color : Colors.grey)),
),
),
),
],
),
Expanded(child: IndexedStack(index: _index, children: const [Center(child: Text('Текст описания')), Center(child: Text('Список отзывов')), Center(child: Text('Условия доставки'))])),
],
);
}
}
