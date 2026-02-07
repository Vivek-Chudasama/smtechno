import 'package:flutter/material.dart';
import 'package:smtechno/db/database_helper.dart';
import 'package:smtechno/model/user.dart';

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

  final _formKey = GlobalKey<FormState>();

  late String gender;
  bool _submitted = false;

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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // NAME
              TextFormField(
                controller: name,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (v) {
                  final value = v?.trim() ?? "";

                  if (value.isEmpty) return "Name is required";

                  if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
                    return "Only letters allowed";
                  }

                  return null;
                },
              ),

              // MOBILE
              TextFormField(
                controller: mobile,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "Mobile"),
                validator: (v) {
                  final value = v?.trim() ?? "";

                  if (value.isEmpty) return "Mobile number required";

                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                    return "Enter valid 10-digit number";
                  }

                  return null;
                },
              ),

              // EMAIL
              TextFormField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Email required";
                  }

                  final value = v.trim().toLowerCase();

                  final allowedDomains = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@(gmail\.com|yahoo\.com|outlook\.com)$',
                  );

                  if (!allowedDomains.hasMatch(value)) {
                    return "Use gmail.com / yahoo.com / outlook.com";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              // GENDER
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

              if (_submitted && gender.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    "Please select gender",
                    style: TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 12),

              // UPDATE BUTTON
              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _submitted = true;
                  });

                  if (!_formKey.currentState!.validate()) return;
                  if (gender.isEmpty) return;

                  await DatabaseHelper.instance.updateUser(widget.user.id!, {
                    "name": name.text.trim(),
                    "mobile": mobile.text.trim(),
                    "email": email.text.trim(),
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
      ),
    );
  }
}
