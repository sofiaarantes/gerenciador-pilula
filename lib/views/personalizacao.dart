import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:projeto/models/beans/customizacao_model.dart';
import 'package:projeto/models/beans/usuario_model.dart';
import 'package:projeto/models/persistencia/psharedpreferences.dart';
import 'package:projeto/repositories/p_customizacao.dart';
import 'package:projeto/repositories/p_user.dart';
import 'package:projeto/sqlite/database_helper.dart';
import 'package:projeto/views/home_page.dart';
import 'package:projeto/views/cadastro_page.dart';

class Personalizacao extends StatefulWidget {
  final String nome;
  final String email;
  final String senha;

  Personalizacao({required this.nome, required this.email, required this.senha});
  @override
  _PersonalizacaoState createState() => _PersonalizacaoState();
}

class _PersonalizacaoState extends State<Personalizacao> {

  @override
  void initState() {
    super.initState();

  }

  String cartela = '';
  int diaAtual = 0;
  String hora = '';
  String mensagem = '';
  double progress = 0;
  DateTime _selectedDate = DateTime.now(); // Variável para armazenar a data selecionada
  String formattedDate = ''; // Variável para armazenar a data formatada como string

  Future<void> _showDatePicker(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2025),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Colors.pink, // Cor da barra superior
            buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
            colorScheme: ColorScheme.light(primary: Colors.pink).copyWith(
              secondary: Colors.pink, // Cor dos ícones
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;

        // Formatar a data selecionada para string
        formattedDate = DateFormat('dd/MM/yyyy').format(_selectedDate);
      });
    }
  }



  // Função para mostrar as opções de cartela
  void _showCartelaOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white.withOpacity(0.9), // Opacidade no fundo
          title: Text('Selecione o tipo da cartela', style: TextStyle(color: Colors.black)),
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

  Future<void> _showTimePicker(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Colors.pink, // Cor do cabeçalho
            buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
            colorScheme: ColorScheme.light(primary: Colors.pink),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        hora = pickedTime.format(context); // Atualiza o horário selecionado
      });
    }
  }
  void _saveCustomizationAndRedirect() async {
    // Criar uma nova Customizacao
    Customizacao newCustomizacao = Customizacao(
      idCustomizacao: 0,
      horaLembrete: formattedDate,
      mensagemLembrete: mensagem,
      cartelaTipo: cartela,
      diaAtual: _selectedDate.day,
    );

    // Obter o helper de banco de dados
    DatabaseHelper dbHelper = DatabaseHelper.instance;

    // Inserir a Customizacao no banco de dados
    await dbHelper.insertCustomizacao(newCustomizacao);

    // Você pode adicionar um redirecionamento aqui, por exemplo, para outra tela
    // Exemplo:
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  Widget _body(){
    return Column(
      children: [
        SingleChildScrollView(
          child: Container(
            width: MediaQuery.of(context).size.width, height: MediaQuery.of(context).size.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 300,
                  height: 200,
                  child: Image.asset('assets/images/calendario.png'),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.5), // Fundo mais escuro
                    borderRadius: BorderRadius.circular(12), // Bordas arredondadas
                  ),
                  child: Column(
                    children: [
                      TextFormField(
                        readOnly: true,
                        onTap: () => _showCartelaOptions(context),
                        controller: TextEditingController(text: cartela.isEmpty ? 'Tipo da Cartela*' : cartela),
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          icon: Icon(Icons.person, color: Colors.white),
                          labelStyle: TextStyle(color: Colors.white),
                          hintText: 'Tipo da Cartela*',
                          hintStyle: TextStyle(color: Colors.white),
                          suffixIcon: IconButton(
                            icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                            onPressed: () => _showCartelaOptions(context),
                          ),
                        ),
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 5.0),
                      Container(
                        child: TextFormField(
                          readOnly: true,
                          onTap: () => _showDatePicker(context),
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            icon: Icon(Icons.calendar_today, color: Colors.white),
                            hintText: _selectedDate == null
                                ? "Data da primeira pílula*"
                                : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                            hintStyle: TextStyle(color: Colors.white),
                            suffixIcon: IconButton(
                              icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                              onPressed: () => _showDatePicker(context),
                            ),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 5.0),
                      Container(
                        child: TextFormField(
                          readOnly: true,
                          onTap: () => _showTimePicker(context), // Abre o seletor de horário
                          controller: TextEditingController(
                            text: hora.isEmpty ? 'Horário do lembrete*' : hora,
                          ),
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha padrão
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha ao focar
                            ),
                            icon: Icon(Icons.access_time, color: Colors.white), // Ícone à esquerda
                            hintText: 'Horário do lembrete*',
                            hintStyle: TextStyle(color: Colors.white), // Estilo do placeholder
                            suffixIcon: IconButton(
                              icon: Icon(Icons.arrow_drop_down, color: Colors.white), // Ícone de seta
                              onPressed: () => _showTimePicker(context),
                            ),
                          ),
                          style: TextStyle(color: Colors.white), // Estilo do texto
                        ),
                      ),
                      Container(
                        child: TextField(
                          onChanged: (text) {
                            mensagem = text;
                          },
                          obscureText: false,
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            icon: Icon(Icons.vpn_key, color: Colors.white),
                            hintText: 'Mensagem do lembrete*',
                            hintStyle: TextStyle(color: Colors.white),
                            labelStyle: TextStyle(color: Colors.white),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 25.0),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade200,
                          padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                          elevation: 3,
                        ),
                        onPressed: _saveCustomizationAndRedirect, // Adiciona o método para salvar e redirecionar
                        child: const Text(
                          'Entrar',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Cadastro()),
                          );
                        },
                        child: Text(
                          'Voltar',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  /// * Método de construção de componentes da tela de BN,
  /// * esta tela encapsula as demais telas exibidas pelas opções do BN
  @override
  Widget build(BuildContext context) {
    if (progress > 0) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width, height: MediaQuery.of(context).size.height,
              child: Image.asset(
                'assets/images/background.jpg',
                fit: BoxFit.cover
              ),
            ),
            Container(
              color: Colors.pink.shade200.withOpacity(0.3),
            ),
            _body(),
          ],
        ),
      ),
    );
  }
}
