import 'package:flutter/material.dart';
import 'todotilepage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> todoItems = [
    {'title': 'Todo Item 1', 'isCompleted': false},
    {'title': 'Todo Item 2', 'isCompleted': true},
    {'title': 'Todo Item 3', 'isCompleted': false},
  ];

  void CreateNewTodo() {
    showDialog(
      context: context,
      builder: (context) {
        String newTodoTitle = '';

        return AlertDialog(
          title: Text('Create New Todo'),

          content: TextField(
            onChanged: (value) {
              newTodoTitle = value;
            },

            decoration: InputDecoration(hintText: 'Enter todo title'),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },

              child: Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  todoItems.add({'title': newTodoTitle, 'isCompleted': false});
                });

                Navigator.of(context).pop();
              },

              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Text('Todo App'),
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),

        backgroundColor: Colors.yellowAccent,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: CreateNewTodo,
        child: Icon(Icons.add),
        backgroundColor: Colors.yellowAccent,
      ),
      body: ListView(
        children: [
          for (var item in todoItems)
            Todotile(
              title: item['title'],
              isCompleted: item['isCompleted'],
              onChanged: (value) {
                setState(() {
                  item['isCompleted'] = value;
                });
              },
            ),
        ],
      ),
    );
  }
}
