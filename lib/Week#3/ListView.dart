// ignore: file_names
import 'package:flutter/material.dart';

class MyAppPage extends StatefulWidget {
  const MyAppPage({super.key, required this.title});
  final String title;
  @override
  State<MyAppPage> createState() => _MyAppPageState();
}
class _MyAppPageState extends State<MyAppPage> { 
  List<String> name = ["hashir", "ahmad", "umar", "adam"];
  @override
  Widget build(BuildContext context) {  
    return Scaffold(
      appBar: AppBar(       
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,        
        title: Text(widget.title),
      ),
      body: ListView.builder(
              itemCount: name.length,
              itemBuilder: (context, index) {
             return ListTile(
             leading: CircleAvatar(child: Text(name[index][0])),
              title: Text(name[index]),
          );
        },
      ),
    );
  }
}
