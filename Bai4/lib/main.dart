import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TodoModel()),
      ],
      child: MaterialApp(
        title: 'Quản lý việc cần làm',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const TodoHomePage(),
      ),
    );
  }
}

class TodoItem {
  final String id;
  final String title;
  final bool isDone;

  const TodoItem({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  TodoItem copyWith({String? id, String? title, bool? isDone}) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }
}

class TodoModel extends ChangeNotifier {
  final List<TodoItem> _items = [
    const TodoItem(id: '1', title: 'Học Flutter', isDone: false),
    const TodoItem(id: '2', title: 'Viết báo cáo', isDone: true),
    const TodoItem(id: '3', title: 'Nộp bài', isDone: false),
  ];

  List<TodoItem> get items => List.unmodifiable(_items);

  int get remaining => _items.where((item) => !item.isDone).length;

  void addTodo(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    _items.add(TodoItem(id: DateTime.now().millisecondsSinceEpoch.toString(), title: trimmed));
    notifyListeners();
  }

  void toggleTodo(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;

    final item = _items[index];
    _items[index] = item.copyWith(isDone: !item.isDone);
    notifyListeners();
  }

  void removeTodo(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}

class TodoHomePage extends StatelessWidget {
  const TodoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final todoModel = context.watch<TodoModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý việc cần làm'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTodoPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple.withValues(alpha: 0.08),
            child: Text(
              'Còn lại: ${todoModel.remaining} việc',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todoModel.items.length,
              itemBuilder: (context, index) {
                final item = todoModel.items[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: item.isDone,
                      onChanged: (_) {
                        context.read<TodoModel>().toggleTodo(item.id);
                      },
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.isDone ? TextDecoration.lineThrough : null,
                        color: item.isDone ? Colors.grey : Colors.black,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        context.read<TodoModel>().removeTodo(item.id);
                      },
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TodoDetailPage(todo: item),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({super.key});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thêm việc mới')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Tên việc cần làm',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.read<TodoModel>().addTodo(controller.text);
                  Navigator.pop(context);
                },
                child: const Text('Thêm'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TodoDetailPage extends StatelessWidget {
  final TodoItem todo;

  const TodoDetailPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final todoModel = context.watch<TodoModel>();
    final foundTodo = todoModel.items.firstWhere(
      (item) => item.id == todo.id,
      orElse: () => todo,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết việc'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              foundTodo.title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Chip(
              label: Text(foundTodo.isDone ? 'Hoàn thành' : 'Chưa xong'),
              backgroundColor: foundTodo.isDone ? Colors.green.shade100 : Colors.orange.shade100,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<TodoModel>().toggleTodo(foundTodo.id);
                    },
                    child: Text(foundTodo.isDone ? 'Đánh dấu chưa xong' : 'Đánh dấu hoàn thành'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  context.read<TodoModel>().removeTodo(foundTodo.id);
                  Navigator.pop(context);
                },
                child: const Text('Xóa việc'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
