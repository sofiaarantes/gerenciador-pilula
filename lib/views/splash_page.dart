import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projeto/controllers/user_controller.dart';
import 'package:projeto/models/persistencia/psharedpreferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.wait([
      Future.delayed(Duration(seconds: 1)),
    ]).then((value) {
      // final isLogged = value[0] as bool;
      Navigator.of(context).pushReplacementNamed(
        // isLogged ? '/home' :
        '/login',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.pinkAccent.shade100,
      child: const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
