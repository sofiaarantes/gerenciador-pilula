import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:projeto/models/beans/nota_model.dart';
import 'package:projeto/models/beans/usuario_model.dart';
import 'package:projeto/models/beans/customizacao_model.dart';

class PNote {
  static const String _noteKey = 'notes';

  Future<void> saveNotes(List<Note> notes) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonList = notes.map((note) => jsonEncode(note.toMap())).toList();
    await prefs.setStringList(_noteKey, jsonList); // Armazena a lista de strings JSON
  }

  Future<List<Note>> getNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(_noteKey); // Obtém a lista de strings JSON

    if (jsonList != null) {
      return jsonList.map((json) => Note.fromMap(jsonDecode(json))).toList(); // Converte para a lista de notas
    }

    return []; // Retorna uma lista vazia se não houver notas
  }

  Future<void> addNote(Note note) async {
    List<Note> notes = await getNotes(); // Obtém a lista atual de notas
    notes.add(note); // Adiciona a nova nota
    await saveNotes(notes); // Salva a lista atualizada de notas
  }
}
