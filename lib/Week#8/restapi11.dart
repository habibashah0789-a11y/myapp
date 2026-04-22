import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RestApi1 extends StatefulWidget {
  const RestApi1({super.key});

  @override
  State<RestApi1> createState() => _RestApi1State();
}

class _RestApi1State extends State<RestApi1> {
  List users = [];
  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/users');

    var response = await http.get(
      url,
      headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
    );
    // debugPrint(response.body.toString());
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      setState(() {
        users = data;
      });
    } else {
      print("Error fetching data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users (No Model)")),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(users[index]['name']),
            subtitle: Text(users[index]['email']),
          );
        },
      ),
    );
  }
}
