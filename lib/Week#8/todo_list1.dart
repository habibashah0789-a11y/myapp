import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ToDoList1 extends StatefulWidget {
  const ToDoList1({super.key});

  @override
  State<ToDoList1> createState() => _ToDoList1State();
}

class _ToDoList1State extends State<ToDoList1> {
  List<String> myTasks = [];
  TextEditingController newTaskFieldCtrl = TextEditingController();
  String tasksPrefKey = "tasks";

  saveTask() async {
    String newTask = newTaskFieldCtrl.text.trim();
    setState(() {
      myTasks.add(newTask);
    });
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setStringList(tasksPrefKey, myTasks);
  }

  removeTask(int i) async {
    setState(() {
      myTasks.removeAt(i);
    });
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setStringList(tasksPrefKey, myTasks);
  }

  getTasks() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      myTasks = pref.getStringList(tasksPrefKey) ?? [];
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(child: TextFormField(controller: newTaskFieldCtrl)),
              ElevatedButton(
                onPressed: () {
                  saveTask();
                },
                child: Text("Add"),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: myTasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(myTasks[index]),
                  trailing: GestureDetector(
                    onTap: () {
                      removeTask(index);
                    },
                    child: Icon(Icons.delete),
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
