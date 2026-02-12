import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_task/main.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<TaskProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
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
                    icon: Icon(Icons.delete),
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
