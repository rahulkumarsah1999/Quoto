import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/controllers/task_controller.dart';
import 'package:task_manager/widgets/profile.dart';
import 'package:task_manager/widgets/quote_card.dart';
import 'package:task_manager/widgets/task_tile.dart';

import '../widgets/task_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final TaskController taskController = Get.put(TaskController());
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      floatingActionButton: Padding(
        padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
        child: TaskDialog(
          hintText: 'Add Task',
          buttonText: 'Add',
          initialValue: '',
          onConfirm:(value) {
            taskController.addTask(value);
          },
        ),
        ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Obx(() {
        return SafeArea(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/images/Logo1.png', height: 80),
                      Padding(
                        padding: EdgeInsets.only(right: screenwidth * 0.02),
                        child: const Profile(),
                      ),
                    ],
                  ),
                  SizedBox(height: screenheight * 0.02),
                  QuoteCard(),
                  SizedBox(height: screenheight * 0.02),
                  Column(
                    children: [
                      SizedBox(
                        height: screenheight*0.47,
                        child: ListView.builder(
                          itemCount: taskController.tasks.length,
                          itemBuilder: (context, index) {
                            final task = taskController.tasks[index];

                            return GestureDetector(
                              onLongPress: () {
                                Get.defaultDialog(
                                  title: 'Edit Task',
                                  content: TaskDialog(
                                    hintText: 'Edit Task',
                                    buttonText: 'Update',
                                    initialValue: task.title,
                                    onConfirm: (value) =>
                                        taskController.editTask(task, value),
                                  ),
                                );
                              },
                              child: TaskTile(
                                task: task,
                                onToggle: () {
                                  taskController.toggleStatus(task);
                                },
                                onDelete: () {
                                  taskController.deleteTask(task);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenheight * 0.02),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
