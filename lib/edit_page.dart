import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../model/user.dart';

class EditPage extends StatefulWidget {
  final User user;

  const EditPage({super.key, required this.user});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late TextEditingController name;
  late TextEditingController mobile;
  late TextEditingController email;

  late String gender;

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.user.name);
    mobile = TextEditingController(text: widget.user.mobile);
    email = TextEditingController(text: widget.user.email);
    gender = widget.user.gender;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit User")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: name),
            TextField(controller: mobile),
            TextField(controller: email),

            Row(
              children: [
                RadioGroup<String>(
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                  child: Row(
                    children: const [
                      Radio(value: "Male"),
                      Text("Male"),
                      SizedBox(width: 20),
                      Radio(value: "Female"),
                      Text("Female"),
                    ],
                  ),
                ),
              ],
            ),

            ElevatedButton(
              onPressed: () async {
                await DatabaseHelper.instance.updateUser(widget.user.id!, {
                  "name": name.text,
                  "mobile": mobile.text,
                  "email": email.text,
                  "gender": gender,
                });

                if (!context.mounted) return;
                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
