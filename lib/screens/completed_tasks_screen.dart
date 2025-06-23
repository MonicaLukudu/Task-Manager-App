import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/colors.dart';
import 'package:flutter_application_1/models/todo.dart';
import 'package:flutter_application_1/widgets/todo_item.dart';

class CompletedTasksScreen extends StatelessWidget {
  final List<ToDo> completedTasks;

  const CompletedTasksScreen({Key? key, required this.completedTasks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tdBGcolor,
      appBar: AppBar(
        backgroundColor: tdBGcolor,
        elevation: 0,
        title: const Text(
          'Completed Tasks',
          style: TextStyle(color: tdBlack),
        ),
        centerTitle: true,
      ),
      body: completedTasks.isEmpty
          ? const Center(
              child: Text(
                'No completed tasks yet!',
                style: TextStyle(fontSize: 18, color: tdGrey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: completedTasks.length,
              itemBuilder: (context, index) {
                final todo = completedTasks[index];
                return ToDoItem(
                  todo: todo,
                  onToDoChanged: (updatedTodo) {
                    // This screen is read-only for completion status,
                    // but we might allow un-completing from here.
                    // For simplicity, let's just print for now or navigate back
                    // to main screen to handle it.
                    print('Toggled completed status for: ${updatedTodo.todoText}');
                    // If you want to allow un-completing from here and update the main list,
                    // you'd need a callback to the parent (Home) screen.
                  },
                  onDeleteItem: (id) {
                    // Deletion from here should also update the main list.
                    // Similar to onToDoChanged, requires a callback to Home.
                    print('Deleted task from completed: $id');
                  },
                  onEditItem: (todo) {
                    // Editing from here should also update the main list.
                    print('Attempted to edit completed task: ${todo.todoText}');
                  },
                );
              },
            ),
    );
  }
}