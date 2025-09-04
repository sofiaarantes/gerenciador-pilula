import 'package:flutter/material.dart';
import 'package:projeto/views/login_page.dart';
import 'package:projeto/views/personalizacao.dart';
import 'package:provider/provider.dart';
import 'package:projeto/providers/user_provider.dart';

class Cadastro extends StatefulWidget {
  @override
  _CadastroState createState() => _CadastroState();
}

class _CadastroState extends State<Cadastro> {
  final formKey = GlobalKey<FormState>();
  bool isVisible = false;

  Widget _body(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Form(
      key: formKey,
      child: Column(
        children: [
          SingleChildScrollView(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    height: 200,
                    child: Image.asset('assets/images/calendario.png'),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        TextFormField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Nome obrigatório";
                            }
                            return null;
                          },
                          onChanged: (value) => userProvider.setNome(value),
                          decoration: InputDecoration(
                            icon: Icon(Icons.person, color: Colors.white),
                            hintText: 'Nome',
                            hintStyle: TextStyle(color: Colors.white),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Email obrigatório";
                            }
                            return null;
                          },
                          onChanged: (value) => userProvider.setEmail(value),
                          decoration: InputDecoration(
                            icon: Icon(Icons.email, color: Colors.white),
                            hintText: 'Email',
                            hintStyle: TextStyle(color: Colors.white),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Senha obrigatória";
                            }
                            return null;
                          },
                          obscureText: !isVisible,
                          onChanged: (value) => userProvider.setSenha(value),
                          decoration: InputDecoration(
                            icon: Icon(Icons.vpn_key, color: Colors.white),
                            hintText: 'Senha',
                            hintStyle: TextStyle(color: Colors.white),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isVisible = !isVisible;
                                });
                              },
                              icon: Icon(
                                isVisible ? Icons.visibility : Icons.visibility_off,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LoginPage()),
                            );
                          },
                          child: Text(
                            'Já tem uma conta? Login',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink.shade200,
                            padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                          ),
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                if (userProvider.isFormValid()) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Personalizacao(
                                        nome: userProvider.nome,
                                        email: userProvider.email,
                                        senha: userProvider.senha,
                                      ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Preencha todos os campos!')),
                                  );
                                }
                              }
                            },
                            child: Text('Continuar', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Image.asset(
                'assets/images/background.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Container(
              color: Colors.pink.shade200.withOpacity(0.3),
            ),
            _body(context),
          ],
        ),
      ),
    );
  }
}
