class Task {
final String title;
final String? description;
bool completed;
Task({required this.title, this.description, this.completed = false});
}


class TodoList {
final List<Task> tasks = [];
void add(Task t) => tasks.add(t);
void remove(Task t) => tasks.remove(t);
void toggle(Task t) => t.completed = !t.completed;
List<Task> filter({bool? completed}) => completed == null ? List.from(tasks) : tasks.where((t) => t.completed == completed).toList();
}