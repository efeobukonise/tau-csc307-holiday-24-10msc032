import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import '../widgets/note_card.dart';
import 'edit_note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _storage = NoteStorage();
  List<Note> _notes = [];
  bool _isLoading = true;

    String _query = '';

  List<Note> get _visibleNotes {
    final query = _query.trim().toLowerCase();
    return _notes.where((note) {
      return note.title.toLowerCase().contains(query) ||
          note.body.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await _storage.load();
    if (!mounted) return;
    setState(() {
      _notes = notes;
      _isLoading = false;
    });
  }

  // Adds a new note, or replaces the old copy of an edited one.
  void _saveNote(Note note) {
    setState(() {
      _notes.removeWhere((existing) => existing.id == note.id);
      _notes.add(note);
      _notes.sort((a, b) {
        if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
        return b.updatedAt.compareTo(a.updatedAt);
      });
    });
    _storage.save(_notes);
  }

  void _deleteNote(Note note) {
    setState(() => _notes.removeWhere((existing) => existing.id == note.id));
    _storage.save(_notes);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${note.title} deleted'),
          showCloseIcon: true,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _saveNote(note),
          ),
        ),
      );
  }

  Future<void> _openEditor([Note? note]) async {
    final saved = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)),
    );
    if (saved != null && mounted) _saveNote(saved);
  }

  Widget _buildList() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    final visible = _visibleNotes;
    if (visible.isEmpty) return const Center(child: Text('No notes found'));

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: visible.length,
      itemBuilder: (context, index) {
        final note = visible[index];
        return NoteCard(
          note: note,
          onTap: () => _openEditor(note),
          onToggleDone: () => _saveNote(note.copyWith(isDone: !note.isDone)),
          onTogglePin: () => _saveNote(note.copyWith(isPinned: !note.isPinned)),
          onDelete: () => _deleteNote(note),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoading ? null : _openEditor,
        icon: const Icon(Icons.add),
        label: const Text('New note'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
                              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search notes',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (text) => setState(() => _query = text),
                ),
              ),
              Expanded(child: _buildList()),
            ],
          ),
        ),
      ),
    );
  }
}