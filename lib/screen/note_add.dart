import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/firestore_service.dart';

class NoteAdd extends StatefulWidget {
  const NoteAdd({super.key});

  @override
  State<NoteAdd> createState() => _NoteAddScreenState();
}

class _NoteAddScreenState extends State<NoteAdd> {
  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController();
    descController = TextEditingController();
  }

  void addNote() async {
    if (titleController.text.trim().isEmpty &&
        descController.text.trim().isEmpty) {
      return;
    }

    await FirestoreService().addNote(
      NoteModel(
        id: '', // 🔥 kosong saja (Firestore auto generate)
        title: titleController.text,
        description: descController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text("New Note"),
        actions: [TextButton(onPressed: addNote, child: const Text("Save"))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Title",
                border: InputBorder.none,
              ),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Created: ${formatDate(now)}",
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: TextField(
                controller: descController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  hintText: "Start typing...",
                  border: InputBorder.none,
                ),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
