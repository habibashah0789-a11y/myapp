import 'package:flutter/material.dart';

class StackScreen extends StatefulWidget {
  const StackScreen({super.key});
  @override
  State<StackScreen> createState() => _StackScreenState();
}
class _StackScreenState extends State<StackScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text("Stack")),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(color: Colors.green, height: 200, width: 200),
          Positioned(
            bottom: -20,
            right: 0,
            child: Container(color: Colors.yellow, height: 100, width: 100),
          ),
        ],
      ),
    );
  }
}
