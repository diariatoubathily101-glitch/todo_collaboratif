import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../viewmodels/task_viewmodel.dart';

class TaskDetailPage extends StatelessWidget {
  final Task task;

  const TaskDetailPage({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails de la tâche"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              task.description,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              "Date limite : ${task.dueDate}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              task.completed
                  ? "✅ Terminée"
                  : "⏳ En cours",
              style: const TextStyle(fontSize: 18),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit),
                label: const Text("Modifier"),

                onPressed: () {
                  final titleController =
                      TextEditingController(
                    text: task.title,
                  );

                  final descriptionController =
                      TextEditingController(
                    text: task.description,
                  );

                  final dueDateController =
                      TextEditingController(
                    text: task.dueDate,
                  );

                  showDialog(
                    context: context,
                    builder: (dialogContext) =>
                        AlertDialog(
                      title: const Text(
                        "Modifier la tâche",
                      ),

                      content:
                          SingleChildScrollView(
                        child: Column(
                          mainAxisSize:
                              MainAxisSize.min,
                          children: [
                            TextField(
                              controller:
                                  titleController,
                              decoration:
                                  const InputDecoration(
                                labelText:
                                    "Titre",
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            TextField(
                              controller:
                                  descriptionController,
                              decoration:
                                  const InputDecoration(
                                labelText:
                                    "Description",
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            TextField(
                              controller:
                                  dueDateController,
                              readOnly: true,
                              decoration:
                                  const InputDecoration(
                                labelText:
                                    "Date limite",
                                suffixIcon:
                                    Icon(Icons
                                        .calendar_today),
                              ),
                              onTap: () async {
                                final selectedDate =
                                    await showDatePicker(
                                  context:
                                      context,
                                  initialDate:
                                      DateTime
                                          .now(),
                                  firstDate:
                                      DateTime(
                                          2020),
                                  lastDate:
                                      DateTime(
                                          2100),
                                );

                                if (selectedDate !=
                                    null) {
                                  dueDateController
                                          .text =
                                      selectedDate
                                          .toIso8601String()
                                          .split(
                                              'T')[0];
                                }
                              },
                            ),
                          ],
                        ),
                      ),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(
                                dialogContext);
                          },
                          child:
                              const Text("Annuler"),
                        ),

                        ElevatedButton(
                          onPressed: () async {
                            task.title =
                                titleController.text
                                    .trim();

                            task.description =
                                descriptionController
                                    .text
                                    .trim();

                            task.dueDate =
                                dueDateController
                                    .text
                                    .trim();

                            await context
                                .read<
                                    TaskViewModel>()
                                .updateTask(
                                    task);

                            Navigator.pop(
                                dialogContext);

                            Navigator.pop(
                                context);
                          },
                          child: const Text(
                              "Enregistrer"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}