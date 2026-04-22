import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ToDoList2 extends StatefulWidget {
  const ToDoList2({super.key});

  @override
  State<ToDoList2> createState() => _ToDoList2State();
}

class _ToDoList2State extends State<ToDoList2> {
  List<Map<String, dynamic>> myTasks = [];
  TextEditingController newTaskFieldCtrl = TextEditingController();
  String tasksPrefKey = "tasks";

  // ✅ Add Task
  saveTask() async {
    String newTask = newTaskFieldCtrl.text.trim();
    if (newTask.isEmpty) return;

    setState(() {
      myTasks.add({"title": newTask, "done": false});
      newTaskFieldCtrl.clear();
    });

    await saveToPrefs();
  }

  // ✅ Save to SharedPreferences (JSON)
  saveToPrefs() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(myTasks);
    pref.setString(tasksPrefKey, jsonString);
  }

  // ✅ Load from SharedPreferences
  getTasks() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? data = pref.getString(tasksPrefKey);

    if (data != null) {
      List decoded = jsonDecode(data);
      setState(() {
        myTasks = List<Map<String, dynamic>>.from(decoded);
      });
    }
  }

  // ✅ Delete Task
  removeTask(int i) async {
    setState(() {
      myTasks.removeAt(i);
    });
    await saveToPrefs();
  }

  // ✅ Toggle Checkbox
  toggleTask(int i, bool? value) async {
    setState(() {
      myTasks[i]["done"] = value ?? false;
    });
    await saveToPrefs();
  }

  @override
  void initState() {
    super.initState();
    getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("To-Do List (Checkbox)")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // 🔹 Input Row
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: newTaskFieldCtrl,
                    decoration: const InputDecoration(
                      hintText: "Enter task...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: saveTask, child: const Text("Add")),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Task List
            Expanded(
              child:
                  myTasks.isEmpty
                      ? const Center(child: Text("No tasks yet"))
                      : ListView.builder(
                        itemCount: myTasks.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: myTasks[index]["done"],
                                onChanged: (value) => toggleTask(index, value),
                              ),
                              title: Text(
                                myTasks[index]["title"],
                                style: TextStyle(
                                  decoration:
                                      myTasks[index]["done"]
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                ),
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => removeTask(index),
                              ),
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
