import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TaskPage(),
    );
  }
}

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {

  List<Map<String, dynamic>> tasks = [];
  final TextEditingController _controller = TextEditingController();

  void addTask() {
    if(_controller.text.isEmpty) return;

    setState(() {
      tasks.add({
        'title': _controller.text,
        'done': false,
        });
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nova tarefa',
                    ),
                  ),
                ),
                IconButton(onPressed: addTask, icon: const Icon(Icons.add)),
              ],
            ),
          ),
          Expanded(
            child:tasks.isEmpty ? const Center(child: Text('Nenhuma tarefa')) :
            ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    tasks[index]['title'],
                    style: TextStyle(
                      decoration: tasks[index]['done'] ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  leading: Checkbox(
                    value: tasks[index]['done'],
                    onChanged: (value) {
                      setState(() {
                        tasks[index]['done'] = value;
                      });
                    }
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        tasks.removeAt(index);
                      });
                    }, 
                    icon: const Icon(Icons.delete)),
                );
              },
            )
          )
        ],
      )
    );
  }
}