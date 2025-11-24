import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'person.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _idCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _pwCtrl = TextEditingController();
  bool _isStudent = true;

  void _register() {
    final newPerson = Person(
      id: _idCtrl.text.trim(),
      name: _nameCtrl.text.trim(),
      isStudent: _isStudent,
      email: _emailCtrl.text.trim(),
      password: _pwCtrl.text,
    );
    users.add(newPerson);
    Navigator.pop(context); // back to welcome page
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sign Up')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          TextField(controller: _idCtrl, decoration: const InputDecoration(labelText: 'ID')),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
          Row(
            children: [
              Checkbox(
                value: _isStudent,
                onChanged: (v) => setState(() => _isStudent = v ?? true),
              ),
              const Text('Student'),
            ],
          ),
          TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: _pwCtrl, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _register, child: const Text('Sign Up')),
        ],
      ),
    ),
  );
}