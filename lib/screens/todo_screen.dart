import 'package:flutter/material.dart';
import '../models/task.dart';


class TodoScreen extends StatefulWidget {
const TodoScreen({super.key});
@override
State<TodoScreen> createState() => _TodoScreenState();
}


class _TodoScreenState extends State<TodoScreen> {
final _todo = TodoList();
final _titleCtrl = TextEditingController();


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Lista de Tareas')),
body: Padding(
padding: const EdgeInsets.all(12.0),
child: Column(children: [
Row(children: [Expanded(child: TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Título'))), IconButton(icon: const Icon(Icons.add), onPressed: _addTask)]),
const SizedBox(height: 8),
Expanded(child: ListView.builder(itemCount: _todo.tasks.length, itemBuilder: (_, i) {
final t = _todo.tasks[i];
return ListTile(
title: Text(t.title, style: TextStyle(decoration: t.completed ? TextDecoration.lineThrough : null)),
subtitle: t.description == null ? null : Text(t.description!),
leading: Checkbox(value: t.completed, onChanged: (_) => setState(() => _todo.toggle(t))),
trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => setState(() => _todo.remove(t))),
);
}))
]),
),
);
}


void _addTask() {
final text = _titleCtrl.text.trim();
if (text.isEmpty) return;
setState(() {
_todo.add(Task(title: text));
_titleCtrl.clear();
});
}
}