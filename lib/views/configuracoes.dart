import 'package:flutter/material.dart';
import 'package:projeto/models/beans/customizacao_model.dart';
import 'package:projeto/repositories/p_customizacao.dart';
import 'package:projeto/views/historico_notas.dart';
import 'package:projeto/views/footer.dart';


class Configuracoes extends StatefulWidget {
  @override
  _ConfiguracoesState createState() => _ConfiguracoesState();
}

class _ConfiguracoesState extends State<Configuracoes> {

  @override
  void initState() {
    super.initState();
    //_loadCustomizacao();
  }

  String cartela = '';
  String hora = 'Horas'; // Valor inicial padrão
  String mensagem = "Hora de Tomar a Pílula"; // Mensagem inicial padrão

  // Função para mostrar as opções de cartela
  void _showCartelaOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white.withOpacity(0.9), // Opacidade no fundo
          title: Text('Selecione o tipo da cartela',
              style: TextStyle(color: Colors.black)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text('21 + 7', style: TextStyle(color: Colors.black)),
                value: '21 + 7',
                groupValue: cartela,
                onChanged: (String? value) {
                  setState(() {
                    cartela = value ?? '';
                  });
                  Navigator.pop(context); // Fecha o dialog após a seleção
                },
              ),
              RadioListTile<String>(
                title: Text('24 + 4', style: TextStyle(color: Colors.black)),
                value: '24 + 4',
                groupValue: cartela,
                onChanged: (String? value) {
                  setState(() {
                    cartela = value ?? '';
                  });
                  Navigator.pop(context); // Fecha o dialog após a seleção
                },
              ),
              RadioListTile<String>(
                title: Text('28', style: TextStyle(color: Colors.black)),
                value: '28',
                groupValue: cartela,
                onChanged: (String? value) {
                  setState(() {
                    cartela = value ?? '';
                  });
                  Navigator.pop(context); // Fecha o dialog após a seleção
                },
              ),
              RadioListTile<String>(
                title: Text('84 + 7', style: TextStyle(color: Colors.black)),
                value: '84 + 7',
                groupValue: cartela,
                onChanged: (String? value) {
                  setState(() {
                    cartela = value ?? '';
                  });
                  Navigator.pop(context); // Fecha o dialog após a seleção
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Função para mostrar o seletor de horário
  Future<void> _showTimePicker(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Colors.pink,
            buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
            colorScheme: ColorScheme.light(primary: Colors.pink).copyWith(
              secondary: Colors.pink,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        // Atualiza o horário selecionado
        hora = pickedTime.format(context);
      });
    }
  }

  // Função para mostrar o dialog de alteração de mensagem
  void _showMensagemDialog(BuildContext context) {
    TextEditingController mensagemController =
    TextEditingController(text: mensagem);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white.withOpacity(0.9),
          title: Text('Alterar Mensagem de Notificação',
              style: TextStyle(color: Colors.black)),
          content: TextField(
            controller: mensagemController,
            decoration: InputDecoration(
              hintText: 'Digite a nova mensagem',
              hintStyle: TextStyle(color: Colors.grey),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancelar', style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  mensagem = mensagemController.text;
                });
                Navigator.pop(context);
              },
              child: Text('Salvar', style: TextStyle(color: Colors.pink)),
            ),
          ],
        );
      },
    );
  }

  // Função para buscar as customizações e atualizar os campos
  // Future<void> _loadCustomizacao() async {
  //   List<Customizacao> customizacoes = await PCustomizacao.getCustomizacoes();
  //   if (customizacoes.isNotEmpty) {
  //     setState(() {
  //       var customizacao = customizacoes[0]; // Pegue o primeiro item
  //       cartela = customizacao.cartelaTipo;
  //       hora = customizacao.horaLembrete.toString().substring(11, 16); // Formato Hora:Minuto
  //       mensagem = customizacao.mensagemLembrete;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.pink.shade200.withOpacity(0.3)),
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 60.0, bottom: 20.0),
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  color: Colors.pink.shade300,
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset('assets/images/foto_de_perfil.jpg',
                            height: 75,
                            width: 75,
                            alignment: Alignment.center),
                      ),
                      SizedBox(height: 10.0),
                      Container(
                        width: double.infinity,
                        child: const Text("Nome de Perfil",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black, fontSize: 18)
                        ),
                      ),
                      SizedBox(height: 10.0),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Container(
                          width: 300, height: 50,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 15.0),
                                child: const Text("email em uso",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 18)
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10.0),
                      // ElevatedButton(
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.pink.shade200,
                      //     padding: EdgeInsets.only(top: 10.0, left: 130.0, right: 130.0, bottom: 10.0),
                      //     elevation: 3,
                      //   ),
                      //   onPressed: () {
                      //     //permitir mudança do texto quando esse botão for presionado
                      //   },
                      //   child: const Text(
                      //     'Alterar',
                      //     textAlign: TextAlign.center,
                      //     style: TextStyle(color: Colors.white),
                      //   ),
                      // ),
                      SizedBox(height: 5.0),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade50,
                        ),
                        onPressed: () async {
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            '/login',
                                (_) => false,
                          );
                        },
                        child: const Text(
                          'Sair',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(bottom: 10.0, top: 30.0),
                  child: Text("Configurações",
                    style: TextStyle(
                        color: Colors.black, fontSize: 24),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      top: 15.0, right: 20.0, bottom: 10.0, left: 20.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Cartela em Uso", // Título da seção
                          style: TextStyle(
                              color: Colors.black, fontSize: 15.0),
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Container(
                          width: 700,
                          height: 60,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 45.0),
                                // Espaçamento maior para o ícone
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: Colors.pink.shade300,
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15.0),
                                  // Move o texto mais para a esquerda
                                  child: Text(
                                    cartela.isEmpty
                                        ? "Nenhuma cartela selecionada"
                                        : "$cartela",
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                    ),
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
                Container(
                  padding: const EdgeInsets.only(
                      right: 20.0, bottom: 25.0, left: 20.0),
                  child: Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade200,
                          padding: EdgeInsets.only(top: 15.0,
                              left: 115.0,
                              right: 115.0,
                              bottom: 15.0),
                          elevation: 3,
                        ),
                        onPressed: () {
                          _showCartelaOptions(context);
                        },
                        child: const Text(
                          'Alterar Cartela',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      top: 15.0, right: 20.0, bottom: 10.0, left: 20.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Horário de Tomar a Pílula",
                            //banco de dado cartela cadastro
                            style: TextStyle(
                                color: Colors.black, fontSize: 15.0)),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Container(
                          width: 700,
                          height: 60,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 45.0),
                                child: Icon(Icons.access_time_outlined,
                                    color: Colors.pink.shade300),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15.0),
                                  child: Text(
                                    hora,
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 18),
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
                Container(
                  padding: const EdgeInsets.only(
                      right: 20.0, bottom: 10.0, left: 20.0),
                  child: Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade200,
                          padding: EdgeInsets.only(top: 15.0,
                              left: 115.0,
                              right: 115.0,
                              bottom: 15.0),
                          elevation: 3,
                        ),
                        onPressed: () {
                          _showTimePicker(context);
                        },
                        child: const Text(
                          'Alterar Horário',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      top: 15.0, right: 20.0, bottom: 10.0, left: 20.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Mensagem de Notificação",
                            //banco de dado cartela cadastro
                            style: TextStyle(
                                color: Colors.black, fontSize: 15.0)),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Container(
                          width: 700,
                          height: 60,
                          color: Colors.white,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 45.0),
                                child: Icon(Icons.mode_comment_outlined,
                                    color: Colors.pink.shade300),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15.0),
                                  child: Text(
                                    mensagem,
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 18),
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
                Container(
                  padding: const EdgeInsets.only(
                      right: 20.0, bottom: 25.0, left: 20.0),
                  child: Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade200,
                          padding: EdgeInsets.only(top: 15.0,
                              left: 105.0,
                              right: 105.0,
                              bottom: 15.0),
                          elevation: 3,
                        ),
                        onPressed: () {
                          _showMensagemDialog(context);
                        },
                        child: const Text(
                          'Alterar Mensagem',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                      top: 15.0, right: 20.0, bottom: 25.0, left: 20.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Histórico de Notas",
                            //banco de dado cartela cadastro
                            style: TextStyle(
                                color: Colors.black, fontSize: 15.0)),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) => HistoricoNotas()),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: Container(
                            width: 700,
                            height: 60,
                            color: Colors.white,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 45.0),
                                  // Espaçamento maior para o ícone
                                  child: Icon(
                                    Icons.event_note_sharp,
                                    color: Colors.pink.shade300,
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15.0),
                                    // Move o texto mais para a esquerda
                                    child: Text(
                                      "Ver Histórico de Notas",
                                      style: const TextStyle(
                                          color: Colors.black, fontSize: 18),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.0),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const Footer(currentIndex: 0),
    );
  }
}
