import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/note_service.dart';

class NoteProvider extends ChangeNotifier {
  final NoteService _noteService = NoteService();
  
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Note> get notes => _filteredNotes;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  // Cargar todas las notas
  Future<void> loadNotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _notes = await _noteService.fetchNotes();
      _applyFilter();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Agregar una nueva nota
  Future<void> addNote(Note note) async {
    try {
      final newNote = await _noteService.createNote(note);
      _notes.insert(0, newNote);
      _applyFilter();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Actualizar una nota
  Future<void> updateNote(Note note) async {
    try {
      final updatedNote = await _noteService.updateNote(note);
      final index = _notes.indexWhere((n) => n.id == updatedNote.id);
      if (index != -1) {
        _notes[index] = updatedNote;
        _applyFilter();
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Eliminar una nota
  Future<void> deleteNote(int id) async {
    try {
      await _noteService.deleteNote(id);
      _notes.removeWhere((note) => note.id == id);
      _applyFilter();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Búsqueda de notas
  void searchNotes(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filteredNotes = List.from(_notes);
    } else {
      _filteredNotes = _notes.where((note) {
        final titleLower = note.titulo.toLowerCase();
        final contentLower = note.contenido.toLowerCase();
        final searchLower = _searchQuery.toLowerCase();
        return titleLower.contains(searchLower) || contentLower.contains(searchLower);
      }).toList();
    }
  }

  // Limpiar error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Filtrar por estado
  List<Note> getNotesByEstado(String estado) {
    return _filteredNotes.where((note) => note.estado == estado).toList();
  }
}
