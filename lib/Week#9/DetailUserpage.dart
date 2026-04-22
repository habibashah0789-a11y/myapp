import 'package:flutter/material.dart';
import 'package:myapp/futureBuilderScreeen.dart';

class DetailUsersPage extends StatelessWidget {
  final User user;

  const DetailUsersPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User HABIBA"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor:  Color.fromARGB(255, 6, 115, 140),
              child: Text(
                user.name[0],
                style: const TextStyle(
                  fontSize: 30,
                  color: Color.fromARGB(255, 195, 212, 11),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            const SizedBox(height: 10),
            Text(user.email),
            const SizedBox(height: 10),
            Text(user.phone),
            const SizedBox(height: 10),
            Text(user.address.street),
          ],
        ),
      ),
    );
  }
}