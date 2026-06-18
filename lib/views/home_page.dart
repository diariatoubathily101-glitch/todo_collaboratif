import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../viewmodels/task_viewmodel.dart';
import 'task_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes tâches"),
      ),

      body: Consumer<TaskViewModel>(
        builder: (context, vm, child) {
          if (vm.tasks.isEmpty) {
            return const Center(
              child: Text("Aucune tâche"),
            );
          }

          return ListView.builder(
            itemCount: vm.tasks.length,
            itemBuilder: (context, index) {
              final task = vm.tasks[index];

              return ListTile(
                title: Text(task.title),

                subtitle: Text(task.description),

                leading: Checkbox(
                  value: task.completed,
                  onChanged: (_) {
                    vm.toggleTask(task);
                  },
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          TaskDetailPage(
                        task: task,
                      ),
                    ),
                  );
                },

                trailing: IconButton(
  icon: const Icon(Icons.delete),
  onPressed: () {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Confirmer la suppression"),
        content: Text(
          'Voulez-vous supprimer "${task.title}" ?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);

              if (task.id != null) {
                await vm.deleteTask(task.id!);
              }
            },
            child: const Text("Supprimer"),
          ),
        ],
      ),
    );
  },
),
              );
            },
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {
          final titleController =
              TextEditingController();

          final descriptionController =
              TextEditingController();

          final dueDateController =
              TextEditingController();

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title:
                  const Text("Nouvelle tâche"),

              content: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  TextField(
                    controller:
                        titleController,
                    decoration:
                        const InputDecoration(
                      labelText: "Titre",
                    ),
                  ),

                  TextField(
                    controller:
                        descriptionController,
                    decoration:
                        const InputDecoration(
                      labelText:
                          "Description",
                    ),
                  ),

                  TextField(
  controller: dueDateController,
  readOnly: true,
  decoration: const InputDecoration(
    labelText: "Date limite",
    suffixIcon: Icon(Icons.calendar_today),
  ),
  onTap: () async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      dueDateController.text =
          selectedDate.toIso8601String().split('T')[0];
    }
  },
),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child:
                      const Text("Annuler"),
                ),

                ElevatedButton(
                  onPressed: () async {
                    await context
                        .read<TaskViewModel>()
                        .addTask(
                          Task(
                            title:
                                titleController
                                    .text,
                            description:
                                descriptionController
                                    .text,
                            dueDate:
                                dueDateController
                                    .text,
                          ),
                        );

                    Navigator.pop(context);
                  },
                  child:
                      const Text("Ajouter"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}