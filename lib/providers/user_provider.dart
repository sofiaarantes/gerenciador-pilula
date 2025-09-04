import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  String _nome = '';
  String _email = '';
  String _senha = '';

  String get nome => _nome;
  String get email => _email;
  String get senha => _senha;

  void setNome(String nome) {
    _nome = nome;
    notifyListeners();
  }

  void setEmail(String email) {
    _email = email;
    notifyListeners();
  }

  void setSenha(String senha) {
    _senha = senha;
    notifyListeners();
  }

  bool isFormValid() {
    return _nome.isNotEmpty && _email.isNotEmpty && _senha.isNotEmpty;
  }
}