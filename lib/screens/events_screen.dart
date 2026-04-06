import 'package:flutter/material.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  List<Map<String, String>> events = [
    {
      "title": "BBQ Night",
      "time": "7 PM",
      "desc": "Food + Music"
    }
  ];

  void addEvent(String title, String time, String desc) {
    setState(() {
      events.add({"title": title, "time": time, "desc": desc});
    });
  }

  void showAddDialog() {
    final title = TextEditingController();
    final time = TextEditingController();
    final desc = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Event"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: title, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: time, decoration: const InputDecoration(labelText: "Time")),
            TextField(controller: desc, decoration: const InputDecoration(labelText: "Description")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              addEvent(title.text, time.text, desc.text);
              Navigator.pop(context);
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events")),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final e = events[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(e["title"]!),
              subtitle: Text("${e["time"]}\n${e["desc"]}"),
            ),
          );
        },
      ),
    );
  }
}