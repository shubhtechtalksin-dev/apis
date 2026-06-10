import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UserScreen(),
    );
  }
}
class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {

  List users = [];

  Future<void> fetchUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      setState(() {
        users = jsonDecode(response.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
      ),

      body:ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  users[index]['name'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(users[index]['email']),
                Text(users[index]['username']),
                Text(
                    "${users[index]['address']['street']}, "
                        "${users[index]['address']['suite']}, "
                        "${users[index]['address']['city']} - "
                        "${users[index]['address']['zipcode']}"
                ),
                Text(users[index]['phone']),
                Text(
                    "Latitude: ${users[index]['address']['geo']['lat']}",
                ),
                Text(
                  "Longitude: ${users[index]['address']['geo']['lng']}",
                ),
                Text(
                  "Website: ${users[index]['website']}",
                ),

                SizedBox(height: 5),

                Text(
                  "Company: ${users[index]['company']['name']}",
                ),

                Text(
                  "Catch Phrase: ${users[index]['company']['catchPhrase']}",
                ),

                Text(
                  "BS: ${users[index]['company']['bs']}",
                ),

                SizedBox(height: 10),


              ],
            ),
          );
        },
      )

    );
  }
}