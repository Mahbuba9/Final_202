import 'package:flutter/material.dart';
//import 'package:gener_round/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../auth/auth_services.dart';
import '../db/note_database.dart';
import 'profile_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final NotesDatabase notesDatabase = NotesDatabase();
  final authService = AuthServices();

  List<dynamic> _notes = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    setState(() => _loading = true);
    try {
      final uid = authService.getCurrentUserUid();
      if (uid == null) return;

      final response = await Supabase.instance.client
          .from('notes')
          .select()
          .eq('uid', uid)
          .order('created_at', ascending: false);

      setState(() {
        _notes = response;
      });
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching notes: $e")),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  void addNote() {
    final TextEditingController contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Note"),
        content: TextField(
          controller: contentController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: "Enter your note here",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              if (contentController.text.isNotEmpty) {
                await notesDatabase.insertNotes(contentController.text);
                fetchNotes();
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void editNote(dynamic noteId, String oldContent) {
    final TextEditingController contentController =
        TextEditingController(text: oldContent);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Note"),
        content: TextField(
          controller: contentController,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await notesDatabase.updateNotes(noteId, contentController.text);
              fetchNotes();
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void deleteNote(dynamic noteId) async {
    await notesDatabase.deleteNotes(noteId);
    fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Notes"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _notes.isEmpty
              ? const Center(
                  child: Text(
                    "No notes yet. Tap + to add one!",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: _notes.length,
                  itemBuilder: (context, index) {
                    final note = _notes[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(
                          note['content'],
                          style: const TextStyle(fontSize: 16),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () =>
                                  editNote(note['id'], note['content']),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteNote(note['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
