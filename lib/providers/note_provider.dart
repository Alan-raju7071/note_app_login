import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:note_app_login/models/note_model.dart';


class NoteProvider with ChangeNotifier {
  List<NoteModel> _notes = [];

  List<NoteModel> get notes => _notes;

  void loadNotes() async {
    final box = Hive.box<NoteModel>('notes');
    _notes = box.values.toList().reversed.toList();
    notifyListeners();
  }

  void addNote(NoteModel note) async {
    final box = Hive.box<NoteModel>('notes');
    await box.add(note);
    loadNotes();
  }

  void updateNote(int index, NoteModel note) async {
    final box = Hive.box<NoteModel>('notes');
    await box.putAt(index, note);
    loadNotes();
  }

  void deleteNoteAt(int index) async {
    final box = Hive.box<NoteModel>('notes');
    await box.deleteAt(index);
    loadNotes();
  }

  List<NoteModel> searchNotes(String query) {
    return _notes.where((note) =>
        note.title.toLowerCase().contains(query.toLowerCase())).toList();
  }
}
