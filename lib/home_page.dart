import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'person.dart';
import 'models/event.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // Helper to navigate based on role
  void _goToRolePage(BuildContext ctx, Person user) {
    if (user.isStudent) {
      Navigator.pushNamed(ctx, '/student');
    } else {
      Navigator.pushNamed(ctx, '/admin');
    }
  }

  @override
  Widget build(BuildContext context) {
    // receive Person from login
    final Person user = ModalRoute.of(context)!.settings.arguments as Person;

    return Scaffold(
      appBar: AppBar(title: const Text('UniEvent Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to UniEvent – your hub for campus activities!',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            const Text('Past Events', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (_, i) {
                  final e = events[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: Image.asset(e.imagePath, width: 60, fit: BoxFit.cover),
                      title: Text(e.title),
                      subtitle: Text(e.description),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () => _goToRolePage(context, user),
              child: const Text('View More'),
            ),
          ],
        ),
      ),
    );
  }
}