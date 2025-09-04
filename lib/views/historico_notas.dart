import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Para formatar datas
import 'package:projeto/models/persistencia/psharedpreferences.dart';
import 'package:projeto/models/beans/nota_model.dart';
import 'package:projeto/views/footer.dart';

class HistoricoNotas extends StatefulWidget {
  @override
  _HistoricoNotasState createState() => _HistoricoNotasState();
}

class _HistoricoNotasState extends State<HistoricoNotas> {
  List<Note> notes = [];
  final PNote cNote = PNote();

  @override
  void initState() {
    super.initState();
    _loadNotes(); // Carregar notas ao iniciar
  }

  void _loadNotes() async {
    notes = await cNote.getNotes(); // Carrega notas do SharedPreferences
    setState(() {}); // Atualiza a interface
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Histórico de Notas"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(); // Volta para a página anterior
          },
        ),
      ),
      body: notes.isEmpty
          ? Center(child: Text("Nenhuma nota encontrada."))
          : ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          String formattedDate = DateFormat('dd/MM/yyyy HH:mm')
              .format(notes[index].createdAt); // Formata a data

          return Card(
            elevation: 5,
            child: ListTile(
              title: Text(notes[index].descricao),
              subtitle: Text(" $formattedDate"), // Mostra a data
            ),
          );
        },
      ),
    );
  }
}
