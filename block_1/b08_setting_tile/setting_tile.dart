import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Настройки')), body: const SettingsDemo())));
class SettingTile extends StatelessWidget {
const SettingTile({super.key, required this.icon, required this.title, required this.action});
final IconData icon;
final String title;
final Widget action;
@override
Widget build(BuildContext context) => ListTile(leading: Icon(icon), title: Text(title), trailing: action);
}
class SettingsDemo extends StatefulWidget {
const SettingsDemo({super.key});
@override
State<SettingsDemo> createState() => _SettingsDemoState();
}
class _SettingsDemoState extends State<SettingsDemo> {
bool _push = true;
@override
Widget build(BuildContext context) {
return ListView(
children: [
SettingTile(icon: Icons.notifications, title: 'Уведомления', action: Switch(value: _push, onChanged: (value) => setState(() => _push = value))),
const SettingTile(icon: Icons.language, title: 'Язык', action: Text('Русский')),
const SettingTile(icon: Icons.lock, title: 'Безопасность', action: Icon(Icons.chevron_right)),
],
);
}
}
