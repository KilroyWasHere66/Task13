import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('To-Do')), body: const ReorderTodo())));
class TodoTile extends StatefulWidget {
const TodoTile({super.key, required this.title});
final String title;
@override
State<TodoTile> createState() => _TodoTileState();
}
class _TodoTileState extends State<TodoTile> {
bool _done = false;
@override
Widget build(BuildContext context) {
return ListTile(leading: Checkbox(value: _done, onChanged: (value) => setState(() => _done = value ?? false)), title: Text(widget.title, style: TextStyle(decoration: _done ? TextDecoration.lineThrough : null)));
}
}
class ReorderTodo extends StatefulWidget {
const ReorderTodo({super.key});
@override
State<ReorderTodo> createState() => _ReorderTodoState();
}
class _ReorderTodoState extends State<ReorderTodo> {
final List<String> _tasks = <String>['Купить молоко', 'Сдать лабораторную', 'Позвонить маме', 'Запустить сборку'];
@override
Widget build(BuildContext context) {
return ReorderableListView(
onReorder: (oldIndex, newIndex) {
if (newIndex > oldIndex) newIndex -= 1;
setState(() => _tasks.insert(newIndex, _tasks.removeAt(oldIndex)));
},
children: [for (final task in _tasks) TodoTile(key: ValueKey(task), title: task)],
);
}
}
