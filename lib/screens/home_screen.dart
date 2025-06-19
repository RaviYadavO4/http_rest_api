import 'package:flutter/material.dart';
import 'package:http_rest_api/model/user.dart';
import 'package:http_rest_api/servces/user_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<User> users = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() => isLoading = true);
    final response = await UserApi.fetchUsers();
    setState(() {
      users = response;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rest API Call')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length + 1,
              itemBuilder: (context, index) {
                if (index < users.length) {
                  final user = users[index];
                  final name = user.fullName;
                  final email = user.email;
                  final imageUrl = user.picture.thumbnail;

                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Material(
                      borderRadius: BorderRadius.circular(8.0),
                      elevation: 5,
                      child: ListTile(
                        leading: ClipOval(
                          child: Image.network(imageUrl, width: 50, height: 50),
                        ),
                        title: Text(name),
                        subtitle: Text(email),
                      ),
                    ),
                  );
                } else {
                  // Loading indicator at the bottom
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : const SizedBox.shrink(),
                    ),
                  );
                }
              },
            ),
    );
  }
}
