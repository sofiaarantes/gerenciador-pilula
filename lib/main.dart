import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:projeto/views/home_page.dart';
import 'package:projeto/views/login_page.dart';
import 'package:projeto/views/splash_page.dart';
import 'package:provider/provider.dart';
import 'package:projeto/providers/user_provider.dart';
import 'package:sqflite/sqflite.dart';

void main() async {
// Avoid errors caused by flutter upgrade.
// Importing 'package:flutter/widgets.dart' is required.
  WidgetsFlutterBinding.ensureInitialized();
// Open the database and store the reference.
  final database = openDatabase(
    // Set the path to the database. Note: Using the `join` function from the
    // `path` package is best practice to ensure the path is correctly
    // constructed for each platform.
    join(await getDatabasesPath(), 'app_database.db'),
    // When the database is first created, create a table to store dogs.
    onCreate: (db, version) {
      // Run the CREATE TABLE statement on the database.
      return db.execute(
        'CREATE TABLE customizacao(idCustomizacao INTEGER PRIMARY KEY, '
            'horaLembrete TEXT, '
            'mensagemLembrete TEXT, '
            'cartelaTipo TEXT, '
            'diaAtual INTEGER',
      );
    },
    // Set the version. This executes the onCreate function and provides a
    // path to perform database upgrades and downgrades.
    version: 1,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: "Trabalho Integrador",
        theme: ThemeData(
          primaryColor: Colors.pinkAccent,
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => SplashPage(),
          '/login': (_) => LoginPage(),
          '/home': (_) => HomePage(),
        },
      ),
    );
  }
}
