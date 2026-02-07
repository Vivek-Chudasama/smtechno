import 'package:flutter/material.dart';
import 'package:smtechno/db/database_helper.dart';
import 'package:smtechno/model/user.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _email = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String gender = "";

  bool _submitted = false; // controls error display

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // NAME
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (v) {
                  final value = v?.trim() ?? "";

                  if (value.isEmpty) {
                    return "Name is required";
                  }

                  if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
                    return "Only letters allowed";
                  }

                  return null;
                },
              ),

              // MOBILE
              TextFormField(
                controller: _mobile,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "Mobile"),
                validator: (v) {
                  final value = v?.trim() ?? "";

                  if (value.isEmpty) {
                    return "Mobile number required";
                  }

                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                    return "Enter valid 10-digit number";
                  }

                  return null;
                },
              ),

              // EMAIL
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Email required";
                  }

                  final email = v.trim().toLowerCase();

                  final allowedDomains = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@(gmail\.com|yahoo\.com|outlook\.com)$',
                  );

                  if (!allowedDomains.hasMatch(email)) {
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

              // only show after submit attempt
              if (_submitted && gender.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    "Please select gender",
                    style: TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 12),

              // SUBMIT
              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _submitted = true;
                  });

                  if (!_formKey.currentState!.validate()) return;

                  if (gender.isEmpty) return;

                  final user = User(
                    name: _name.text.trim(),
                    mobile: _mobile.text.trim(),
                    email: _email.text.trim(),
                    gender: gender,
                  );

                  await DatabaseHelper.instance.insertUser(user.toMap());

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Saved")));

                  // RESET FORM
                  _formKey.currentState!.reset();
                  _name.clear();
                  _mobile.clear();
                  _email.clear();

                  setState(() {
                    gender = "";
                    _submitted = false; // reset validation state
                  });
                },
                child: const Text("Submit"),
              ),

              // VIEW USERS
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/view');
                },
                child: const Text("View Users"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
