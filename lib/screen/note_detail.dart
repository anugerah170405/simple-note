import 'package:flutter/material.dart';
import 'package:note_app/services/firestore_service.dart';
import '../models/note_model.dart';

class NoteDetail extends StatefulWidget {
  final NoteModel note;

  const NoteDetail({super.key, required this.note});

  @override
  State<NoteDetail> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetail> {
  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.note.title);
    descController = TextEditingController(text: widget.note.description);
  }

  void updateNote() async {
    if (titleController.text.trim().isEmpty &&
        descController.text.trim().isEmpty) {
      return;
    }

    await FirestoreService().updateNote(
      NoteModel(
        id: widget.note.id,
        title: titleController.text,
        description: descController.text,
        createdAt: widget.note.createdAt,
        updatedAt: DateTime.now(),
      ),
    );

    Navigator.pop(context);
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titleController.text),
        actions: [TextButton(onPressed: updateNote, child: const Text("Save"))],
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
              child: Row(
                children: [
                  Text(
                    "Created: ${formatDate(widget.note.createdAt)}",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),

                  SizedBox(width: 15,),
                  
                   Text(
                    "Updated: ${formatDate(widget.note.createdAt)}",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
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
