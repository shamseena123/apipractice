import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserScreen extends StatelessWidget {
  UserScreen({super.key});

  final Map<String, dynamic> userJson = {
    "id": 1,
    "name": "Ajmal",
    "email": "ajmal@test.com",
    "phone": "9876543210",
    "address": {"city": "Calicut", "street": "Kallai Road"},
  };

  @override
  Widget build(BuildContext context) {
    UserModel user = UserModel.fromJson(userJson);

    return Scaffold(
      appBar: AppBar(title: const Text("User Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ID: ${user.id}"),
                const SizedBox(height: 8),

                Text("Name: ${user.name}"),
                const SizedBox(height: 8),

                Text("Email: ${user.email}"),
                const SizedBox(height: 8),

                Text("Phone: ${user.phone}"),

                const Divider(),

                Text("City: ${user.address.city}"),
                Text("Street: ${user.address.street}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
