import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Локальная тема')), body: const LocalThemeDemo())));
class LocalThemeDemo extends StatelessWidget {
const LocalThemeDemo({super.key});
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
FilledButton(onPressed: () {}, child: const Text('Обычная кнопка темы приложения')),
const SizedBox(height: 24),
Theme(
data: Theme.of(context).copyWith(filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: Colors.green))),
child: Card(child: Padding(padding: const EdgeInsets.all(16), child: FilledButton(onPressed: () {}, child: const Text('Зелёная кнопка только в карточке')))),
),
],
),
);
}
}
