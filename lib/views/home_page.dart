import 'package:flutter/material.dart';
import 'package:projeto/models/beans/nota_model.dart';
import 'package:projeto/models/persistencia/psharedpreferences.dart';
import 'package:projeto/views/duvidas.dart';
import 'package:projeto/views/esqueci.dart';
import 'package:projeto/views/footer.dart';
import 'package:projeto/views/pilula_funciona.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Note> notes = [];
  final PNote cNote = PNote();

  int diaAtual = 1; // Número inicial de dias ativos
  final int totalDias = 28; // Total de dias

  void incrementarDia() {
    // Incrementa o número de dias até o total máximo
    setState(() {
      if (diaAtual < totalDias) {
        diaAtual++;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _loadNotes();  // Carregar notas ao iniciar
  }

  void _loadNotes() async {
    notes = await cNote.getNotes();
    setState(() {});
  }

  void _showAddNoteDialog(BuildContext context) {
    TextEditingController _noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Adicionar Nota'),
          content: TextField(
            controller: _noteController,
            maxLength: 500,
            decoration: InputDecoration(
              hintText: 'Digite sua nota aqui (ex: hoje senti náuseas)',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Fecha o diálogo sem salvar
              },
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                // Note newNote = Note(
                //   id: notes.isNotEmpty ? notes.last.id + 1 : 1,
                //   descricao: _noteController.text,
                //   createdAt: DateTime.now(), // Adicionando a data e hora atuais
                // );
                // cNote.addNote(newNote); // Salvar a nova nota
                // _loadNotes(); // Atualizar a lista de notas
                // Navigator.of(context).pop(); // Fecha o diálogo após salvar
              },
              child: Text('Salvar'),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              color: Colors.pink.shade200.withOpacity(0.2),
              child: Column(
                children: [
                  Container(
                    width: double.infinity, // Largura máxima
                    height: 400,
                    color: Colors.white,
                    child: Container(
                      color: Colors.pink.shade300,  // Cor do fundo alterada
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              color: Colors.pink.shade300,  // Cor do círculo alterada
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '$diaAtual/$totalDias',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Dias ativos',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          TextButton(
                            onPressed: incrementarDia, // Chama a função ao clicar
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.pink.shade300,  // Cor do botão alterada
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            ),
                            child: Text(
                              'PÍLULA TOMADA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30.0, bottom: 10.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Container(
                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('assets/images/notas.png'), // Caminho da imagem no pubspec.yaml
                                    fit: BoxFit.cover, // Ajusta a imagem ao tamanho do container
                                  ),
                                ),
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  padding: EdgeInsets.only(bottom: 15.0, right: 16.0),
                                  alignment: AlignmentDirectional.bottomEnd,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.all(Radius.circular(50)),
                                    child: Container(
                                      color: Colors.white,
                                      child: Container(
                                        color: Colors.pink,
                                        child: IconButton(
                                          onPressed: () {
                                            _showAddNoteDialog(context);
                                          },
                                          icon: Icon(Icons.add, color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 15.0),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => PilulaFunciona()),
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Container(
                                width: 150, height: 200,
                                color: Colors.white,
                                child: Container(
                                    width: 50, height: 50,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/pilula.png'), // Caminho da imagem no pubspec.yaml
                                        fit: BoxFit.cover, // Ajusta a imagem ao tamanho do container
                                      ),
                                    ),
                                    padding: EdgeInsets.only(bottom: 15.0, right: 16.0),
                                    alignment: AlignmentDirectional.bottomEnd,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.all(Radius.circular(50)),
                                    )),
                              ),
                            ),
                          ),
                          SizedBox(width: 15.0),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => Duvidas()),
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Container(
                                width: 150, height: 200,
                                color: Colors.white,
                                child: Container(
                                    width: 50, height: 50,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/duvida.png'), // Caminho da imagem no pubspec.yaml
                                        fit: BoxFit.cover, // Ajusta a imagem ao tamanho do container
                                      ),
                                    ),
                                    padding: EdgeInsets.only(bottom: 15.0, right: 16.0),
                                    alignment: AlignmentDirectional.bottomEnd,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.all(Radius.circular(50)),
                                    )),
                              ),
                            ),
                          ),
                          SizedBox(width: 15.0),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => EsqueciPilula()),
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Container(
                                width: 150, height: 200,
                                color: Colors.white,
                                child: Container(
                                    width: 50, height: 50,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/esqueci.png'), // Caminho da imagem no pubspec.yaml
                                        fit: BoxFit.cover, // Ajusta a imagem ao tamanho do container
                                      ),
                                    ),
                                    padding: EdgeInsets.only(bottom: 15.0, right: 16.0),
                                    alignment: AlignmentDirectional.bottomEnd,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.all(Radius.circular(50)),
                                    )),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const Footer(currentIndex: 1),
    );
  }
}



