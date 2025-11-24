import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'models/event.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({Key? key}) : super(key: key);
  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  String _selectedMonth = '${DateTime.now().month}';

  List<Event> get _monthEvents {
    final month = int.parse(_selectedMonth);
    return events.where((e) => e.date.month == month).toList();
  }

  void _addEvent() {
    // simple demo: add a placeholder event
    final newEv = Event(
      title: 'New Event',
      description: 'Description here',
      imagePath: 'assets/default.jpg',
      date: DateTime.now().add(const Duration(days: 30)),
    );
    setState(() => events.add(newEv));
  }

  void _deleteEvent(Event ev) => setState(() => events.remove(ev));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Admin Dashboard')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Month dropdown
          DropdownButton<String>(
            value: _selectedMonth,
            items: List.generate(12, (i) => (i + 1).toString())
                .map((m) => DropdownMenuItem(value: m, child: Text('Month $m')))
                .toList(),
            onChanged: (v) => setState(() => _selectedMonth = v!),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: _monthEvents.length,
              itemBuilder: (_, i) {
                final ev = _monthEvents[i];
                return Card(
                  child: ListTile(
                    leading: Image.asset(ev.imagePath, width: 60, fit: BoxFit.cover),
                    title: Text(ev.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ev.description),
                        const SizedBox(height: 4),
                        Text('Participants: ${ev.participants.join(', ')}'),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteEvent(ev),
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(onPressed: _addEvent, child: const Text('Add Event')),
        ],
      ),
    ),
  );
}