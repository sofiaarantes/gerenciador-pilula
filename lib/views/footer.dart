import 'package:flutter/material.dart';
import 'package:projeto/views/configuracoes.dart';
import 'package:projeto/views/conteudos.dart';
import 'package:projeto/views/home_page.dart';

class Footer extends StatelessWidget {
  final int currentIndex;

  const Footer({Key? key, required this.currentIndex}) : super(key: key);

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => Configuracoes()),
        );
        break;
      case 1:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomePage()),
        );
        break;
      case 2:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => Conteudos()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.settings, color: Colors.pink),
          label: 'Configurações',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.home, color: Colors.pink),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.book, color: Colors.pink),
          label: 'Conteúdos',
        ),
      ],
      currentIndex: currentIndex,
      selectedItemColor: Colors.pink,
      unselectedItemColor: Colors.pink.shade200,
      selectedLabelStyle: const TextStyle(
        color: Colors.blue,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: const TextStyle(
        color: Colors.grey,
      ),
      onTap: (index) => _onItemTapped(context, index),
    );
  }
}
