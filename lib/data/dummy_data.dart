import '../person.dart';
import '../models/event.dart';

// -------------------------------------------------
// Users (saved in‑memory)
List<Person> users = [
  Person(
    id: 'admin',
    name: 'Admin',
    isStudent: false,
    email: 'admin@uni.edu',
    password: 'admin123',
  ),
  // add more demo students if you like
];

// -------------------------------------------------
// Events (pre‑populated)
List<Event> events = [
  Event(
    title: 'Orientation',
    description: 'Welcome ceremony for new students.',
    imagePath: 'assets/welcomeevent.jpg',
    date: DateTime.now().add(const Duration(days: 2)),
  ),
  Event(
    title: 'Tech Talk',
    description: 'AI trends in 2025.',
    imagePath: 'assets/techtalk.jpg',
    date: DateTime.now().add(const Duration(days: 9)),
  ),
  // …more events
];