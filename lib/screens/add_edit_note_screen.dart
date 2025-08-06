
import 'package:flutter/material.dart';
import 'package:note_app_login/models/note_model.dart';
import 'package:note_app_login/providers/note_provider.dart';
import 'package:provider/provider.dart';


class AddEditNoteScreen extends StatefulWidget {
  final NoteModel? note;
  final int? index;

  const AddEditNoteScreen({super.key, this.note, this.index});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final _title = TextEditingController();
  final _desc = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _title.text = widget.note!.title;
      _desc.text = widget.note!.description;
    }
  }

  void _saveNote() {
    final note = NoteModel(
        title: _title.text,
        description: _desc.text,
        createdAt: DateTime.now());

    final provider = Provider.of<NoteProvider>(context, listen: false);
    if (widget.index != null) {
      provider.updateNote(widget.index!, note);
    } else {
      provider.addNote(note);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.note == null ? 'Add Note' : 'Edit Note')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _title, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: _desc, maxLines: 5, decoration: InputDecoration(labelText: 'Description')),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveNote, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
