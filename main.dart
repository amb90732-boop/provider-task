import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_task/second_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TaskProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class TaskProvider extends ChangeNotifier {
  List<String> tasks = [];
  List<bool> done = [];

  void addTask(String title) {
    tasks.add(title);
    done.add(false);
    notifyListeners();
  }

  void delete(int index) {
    tasks.removeAt(index);
    done.removeAt(index);
    notifyListeners();
  }

  void toggle(int index) {
    done[index] = !done[index];
    notifyListeners();
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    var provider = Provider.of<TaskProvider>(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.black,
        backgroundColor: Colors.blueGrey,
        child: Icon(Icons.arrow_forward),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SecondPage()),
          );
        },
      ),
      appBar: AppBar(
        title: const Text('To-Do page1'),
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 75, 72, 63),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Add a Task',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                provider.addTask(controller.text);
                controller.clear();
              }
            },
            child: Icon(Icons.add),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: provider.done[index],
                    onChanged: (value) {
                      provider.toggle(index);
                    },
                  ),
                  title: Text(
                    provider.tasks[index],
                    style: TextStyle(
                      decoration: provider.done[index]
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      provider.delete(index);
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
