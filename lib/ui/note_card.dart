import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback? onTap;

  const NoteCard({
    super.key,
    required this.note,
    this.onTap,
  });

  String formatDate(DateTime date) {
    return "${date.day} ${_monthName(date.month)}";
  }

  String _monthName(int month) {
    const months = [
      "", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month];
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,

      title: Text(
        note.title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 24
        ),
      ),

      subtitle: Text(
        note.description,
        maxLines: 5,
        overflow: TextOverflow.ellipsis,
      ),

      trailing: Text(
        formatDate(note.createdAt),
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
    );
  }
}