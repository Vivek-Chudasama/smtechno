import 'package:flutter/material.dart';
import 'package:smtechno/db/database_helper.dart';
import 'package:smtechno/edit_page.dart';
import 'package:smtechno/model/user.dart';

class ViewUsersPage extends StatefulWidget {
  const ViewUsersPage({super.key});

  @override
  State<ViewUsersPage> createState() => _ViewUsersPageState();
}

class _ViewUsersPageState extends State<ViewUsersPage> {
  List<User> users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    final data = await DatabaseHelper.instance.getUsers();

    setState(() {
      users = data
          .map(
            (e) => User(
              id: e['id'],
              name: e['name'],
              mobile: e['mobile'],
              email: e['email'],
              gender: e['gender'],
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, i) {
          final u = users[i];

          return Card(
            child: Column(
              children: [
                rowTile("Name", u.name, Colors.white),
                rowTile("Mobile", u.mobile, Colors.grey.shade200),
                rowTile("Email", u.email, Colors.white),
                rowTile("Gender", u.gender, Colors.grey.shade200),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EditPage(user: u)),
                        );
                        loadUsers();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Delete?"),
                            content: const Text("Are you sure?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("No"),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await DatabaseHelper.instance.deleteUser(
                                    u.id!,
                                  );

                                  if (!context.mounted) return;
                                  Navigator.pop(context);
                                  loadUsers();
                                },
                                child: const Text("Yes"),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget rowTile(String title, String value, Color color) {
    return Container(
      color: color,
      padding: const EdgeInsets.all(10),
      width: double.infinity,
      child: Text("$title : $value"),
    );
  }
}
