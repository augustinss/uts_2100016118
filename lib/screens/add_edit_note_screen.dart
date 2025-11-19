import 'package:uts/models/note.dart';
import 'package:uts/services/auth_service.dart';
import 'package:uts/services/notes_service.dart';
import 'package:flutter/material.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Note? note;
  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  final _notesService = NotesService();
  final _auth = AuthService();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleCtrl.text = widget.note!.title;
      _contentCtrl.text = widget.note!.content;
    }
  }

  Future<void> _save() async {
    final user = _auth.currentUser;
    if (user == null) return;
    if (_titleCtrl.text.trim().isEmpty && _contentCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Isi judul atau konten')));
      return;
    }
    setState(() => _loading = true);
    try {
      if (widget.note == null) {
        await _notesService.addNote(userId: user.uid, title: _titleCtrl.text.trim(), content: _contentCtrl.text.trim());
      } else {
        await _notesService.updateNote(id: widget.note!.id, title: _titleCtrl.text.trim(), content: _contentCtrl.text.trim());
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.note != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Catatan' : 'Tambah Catatan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _titleCtrl, decoration: const InputDecoration(hintText: 'Judul')),
          const SizedBox(height: 12),
          Expanded(child: TextField(controller: _contentCtrl, decoration: const InputDecoration(hintText: 'Isi catatan'), maxLines: null, expands: true, textAlignVertical: TextAlignVertical.top)),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _loading ? null : _save, child: _loading ? const CircularProgressIndicator() : const Text('Simpan')),
        ]),
      ),
    );
  }
}
