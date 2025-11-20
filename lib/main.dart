import 'package:flutter/material.dart';

void main() {
  runApp(const WritingApp());
}

class WritingApp extends StatelessWidget {
  const WritingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Writing Platform (Simple)',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> notes = []; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Writing Platform")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final text = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditorPage()),
          );
          if (text != null) {
            setState(() => notes.add(text));
          }
        },
      ),
      body: notes.isEmpty
          ? const Center(
              child: Text(
                "No notes yet.\nPress + to add one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, i) {
                return Card(
                  child: ListTile(
                    title: Text(
                      notes[i],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => _openNote(notes[i]),
                  ),
                );
              },
            ),
    );
  }

  void _openNote(String text) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ViewPage(note: text)),
    );
  }
}

class EditorPage extends StatefulWidget {
  const EditorPage({super.key});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Write Note"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              Navigator.pop(context, controller.text);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: TextField(
          controller: controller,
          maxLines: null,
          expands: true,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Write something...",
          ),
        ),
      ),
    );
  }
}

class ViewPage extends StatelessWidget {
  final String note;

  const ViewPage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("View Note")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          note,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
