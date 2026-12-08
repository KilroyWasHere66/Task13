import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Настройки')), body: const GroupedSettings())));
class SettingsGroup extends StatelessWidget {
const SettingsGroup({super.key, required this.title, required this.children});
final String title;
final List<Widget> children;
@override
Widget build(BuildContext context) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
Container(
margin: const EdgeInsets.symmetric(horizontal: 16),
decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
child: Column(children: [for (var i = 0; i < children.length; i++) ...[children[i], if (i < children.length - 1) const Divider(height: 1)]]),
),
],
);
}
}
class GroupedSettings extends StatelessWidget {
const GroupedSettings({super.key});
@override
Widget build(BuildContext context) {
return ListView(
children: const [
SettingsGroup(title: 'АККАУНТ', children: [ListTile(leading: Icon(Icons.person), title: Text('Профиль'), trailing: Icon(Icons.chevron_right)), ListTile(leading: Icon(Icons.lock), title: Text('Безопасность'), trailing: Icon(Icons.chevron_right))]),
SettingsGroup(title: 'ПРИЛОЖЕНИЕ', children: [ListTile(leading: Icon(Icons.notifications), title: Text('Уведомления'), trailing: Icon(Icons.chevron_right)), ListTile(leading: Icon(Icons.language), title: Text('Язык'), trailing: Text('Русский')), ListTile(leading: Icon(Icons.palette), title: Text('Тема'), trailing: Icon(Icons.chevron_right))]),
],
);
}
}
