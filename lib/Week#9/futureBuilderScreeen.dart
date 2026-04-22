import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/DetailUserpage.dart';

// MODEL
class Address {
  String street;
  //String city;
  Address({
    required this.street,
    //required this.city,
  });
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'],
      //city: json['city']
    );
  }
}

class User {
  int id;
  String name;
  String email;
  String phone;
  Address address;
  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
  });
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      address: Address.fromJson(json["address"]),
    );
  }
}

// UI
class FutureBuilderScreen extends StatefulWidget {
  const FutureBuilderScreen({super.key});

  @override
  State<FutureBuilderScreen> createState() => _FutureBuilderScreenState();
}

class _FutureBuilderScreenState extends State<FutureBuilderScreen> {
  Future<List<User>> fetchUsers() async {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/users');

    var response = await http.get(
      url,
      headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception("Error fetching data");
    }
  }

  @override
  Widget build(BuildContext context) {      //build function is called every time the state changes, so we should not call fetchUsers() here direectly, because it with cause an infinite Loop of fetching data  
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users "),
        elevation: 2,
        backgroundColor: const Color.fromARGB(255, 84, 196, 28),
        foregroundColor: const Color.fromARGB(255, 148, 202, 68),
      ),
      body: FutureBuilder<List<User>>(
        future: fetchUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color.fromARGB(255, 78, 240, 3),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final users = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: users.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                          DetailUsersPage (user: users[index]),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 89, 199, 17),
                      child: Text(
                        users[index].name[0],
                        style: const TextStyle(
                          color: Color.fromARGB(255, 12, 114, 230),
                        ),
                      ),
                    ),
                    title: Text(
                      users[index].name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    //subtitle: Text(users[index].email),
                    subtitle: Text(users[index].phone),
                    trailing: Text(users[index].address.street),
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text("No data found"));
          }
        },
      ),
    );
  }
}
