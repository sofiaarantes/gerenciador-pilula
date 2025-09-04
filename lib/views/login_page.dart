import 'package:flutter/material.dart';
import 'package:projeto/controllers/user_controller.dart';
import 'package:projeto/models/persistencia/psharedpreferences.dart';
import 'package:projeto/views/home_page.dart';
import 'package:projeto/views/cadastro_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  bool isVisible = false;

  final formKey = GlobalKey<FormState>();
  Future<void> login() async {
    bool isAuthenticated = await CUser.authenticate(
        emailController.text, senhaController.text
    );

    if (isAuthenticated) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Email ou senha incorretos!')),
      );
    }
  }

  Widget _body() {
    return Column(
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
                    color: Colors.grey.withOpacity(0.5), // Fundo mais escuro
                    borderRadius: BorderRadius.circular(12), // Bordas arredondadas
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: emailController,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Email obrigatório";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Email',
                            labelStyle: TextStyle(color: Colors.white),
                            icon: Icon(Icons.email, color: Colors.white),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha branca
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha branca quando focado
                            ),
                          ),
                          style: TextStyle(color: Colors.white), // Texto digitado branco
                        ),
                        TextFormField(
                          controller: senhaController,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Senha obrigatória";
                            }
                            return null;
                          },
                          obscureText: !isVisible,
                          decoration: InputDecoration(
                            labelText: 'Senha',
                            labelStyle: TextStyle(color: Colors.white),
                            icon: Icon(Icons.vpn_key, color: Colors.white),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha branca
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.white), // Linha branca quando focado
                            ),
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
                          style: TextStyle(color: Colors.white), // Texto digitado branco
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Cadastro(),
                              ),
                            );
                          },
                          child: Text(
                            'Não tem uma conta? Cadastre-se!',
                            style:
                            TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ),
                        Container(height: 15.0),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink.shade200,
                            padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                            elevation: 3,
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              login();
                            }
                          },
                          child: Text(
                            'Login',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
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
            _body(),
          ],
        ),
      ),
    );
  }
}
