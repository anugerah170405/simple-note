import 'package:flutter/material.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/screen/note_add.dart';
import 'package:note_app/screen/note_detail.dart';
import 'package:note_app/services/firestore_service.dart';
import 'package:note_app/ui/note_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SIMPLE NOTE')),
      body: StreamBuilder<List<NoteModel>>(
        stream: FirestoreService().getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No notes yet"));
          }

          final notes = snapshot.data!;

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              return Dismissible(
                key: Key(note.id),
                direction: DismissDirection.endToStart,

                background: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red[300],
                  child: const Icon(Icons.delete, color: Colors.white),
                ),

                onDismissed: (_) {
                  FirestoreService().deleteNote(note.id);
                },

                child: NoteCard(
                  note: note,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => NoteDetail(note: note)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NoteAdd()),
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.add), Text('New Note')],
        ),
      ),
    );
  }
}
