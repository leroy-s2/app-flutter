import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import '../models/note.dart';

class NoteService {
  // If you run on a physical device, pass `baseHost` with your machine IP, e.g. 'http://192.168.1.10:8081'
  final String baseHost;

  NoteService({String? baseHost}) : baseHost = baseHost ?? _defaultHost();

  // Build the API base URL
  String get _baseUrl => '$baseHost/api/notes';

  // Default host selection depending on the platform/emulator
  static String _defaultHost() {
    // Web builds can reach localhost directly
    if (kIsWeb) return 'http://localhost:8081';

    // Android emulator (QEMU) uses 10.0.2.2 to reach host machine's localhost
    if (defaultTargetPlatform == TargetPlatform.android) return 'http://10.0.2.2:8081';

    // iOS simulator, desktop, and other platforms: localhost
    return 'http://localhost:8081';
  }

  // Obtener todas las notas
  Future<List<Note>> fetchNotes() async {
    try {
  final response = await http.get(Uri.parse(_baseUrl));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Note.fromJson(json)).toList();
      } else {
        throw Exception('Error ${response.statusCode}: No se pudieron obtener las notas');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // Obtener una nota específica por ID
  Future<Note> fetchNoteById(int id) async {
    try {
  final response = await http.get(Uri.parse('$_baseUrl/$id'));
      
      if (response.statusCode == 200) {
        return Note.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Nota no encontrada');
      } else {
        throw Exception('Error ${response.statusCode}: No se pudo obtener la nota');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // Crear una nueva nota
  Future<Note> createNote(Note note) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(note.toJson()),
      );
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return Note.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Error ${response.statusCode}: No se pudo crear la nota');
      }
    } catch (e) {
      throw Exception('Error al crear la nota: $e');
    }
  }

  // Actualizar una nota existente
  Future<Note> updateNote(Note note) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/${note.id}'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(note.toJson()),
      );
      
      if (response.statusCode == 200) {
        return Note.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Error ${response.statusCode}: No se pudo actualizar la nota');
      }
    } catch (e) {
      throw Exception('Error al actualizar la nota: $e');
    }
  }

  // Eliminar una nota
  Future<void> deleteNote(int id) async {
    try {
  final response = await http.delete(Uri.parse('$_baseUrl/$id'));
      
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Error ${response.statusCode}: No se pudo eliminar la nota');
      }
    } catch (e) {
      throw Exception('Error al eliminar la nota: $e');
    }
  }
}
