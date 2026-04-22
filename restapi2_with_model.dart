import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// MODEL
class User {
  int id;
  String name;
  String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name'], email: json['email']);
  }
}

// UI
class RestApi2WithModel extends StatefulWidget {
  const RestApi2WithModel({super.key});

  @override
  State<RestApi2WithModel> createState() => _RestApi2WithModelState();
}

class _RestApi2WithModelState extends State<RestApi2WithModel> {
  List<User> users = [];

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

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      List<User> loadedUsers = data.map((json) => User.fromJson(json)).toList();

      setState(() {
        users = loadedUsers;
      });
    } else {
      print("Error fetching data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users (With Model)")),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(users[index].name),
            subtitle: Text(users[index].email),
          );
        },
      ),
    );
  }
}
