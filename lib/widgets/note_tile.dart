import 'package:uts/models/note.dart';
import 'package:uts/screens/add_edit_note_screen.dart';
import 'package:uts/services/notes_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NoteTile extends StatelessWidget {
  final Note note;
  const NoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final notesService = NotesService();
    final date = DateFormat.yMMMd().add_jm().format(note.updatedAt.toLocal());
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(note.title.isEmpty ? '(Tanpa judul)' : note.title),
        subtitle: Text('${note.content.length > 100 ? note.content.substring(0, 100) + '...' : note.content}\n$date'),
        isThreeLine: true,
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddEditNoteScreen(note: note))),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () async {
            final ok = await showDialog<bool>(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Hapus catatan?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
                  TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
                ],
              ),
            );
            if (ok == true) {
              await notesService.deleteNote(note.id);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Catatan dihapus')));
            }
          },
        ),
      ),
    );
  }
}
