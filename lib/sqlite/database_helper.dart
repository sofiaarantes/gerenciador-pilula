import 'package:path/path.dart';
import 'package:projeto/models/beans/customizacao_model.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    // Criação das tabelas
    await db.execute('''
      CREATE TABLE usuario(
        id_usuario INTEGER PRIMARY KEY,
        nome TEXT,
        email TEXT,
        senha TEXT,
        id_customizacao INTEGER,
        FOREIGN KEY(id_customizacao) REFERENCES customizacao(id_customizacao)
      )
    ''');
    await db.execute('''
      CREATE TABLE customizacao(
        id_customizacao INTEGER PRIMARY KEY,
        hora_lembrete TIMESTAMP,
        mensagem_lembrete TEXT,
        cartela_tipo TEXT,
        diaAtual INTEGER
      )
    ''');
  }

  // Define a function that inserts dogs into the database
  Future<void> insertCustomizacao(Customizacao customizacao) async {
    // Get a reference to the database.
    final db = await database;

    // Insert the Dog into the correct table. You might also specify the
    // `conflictAlgorithm` to use in case the same dog is inserted twice.
    //
    // In this case, replace any previous data.
    await db.insert(
      'Customizações',
      customizacao.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
