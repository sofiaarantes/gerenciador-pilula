class Note {
  final int id;
  final String descricao;
  final DateTime createdAt;
  final int idUsuario;

  Note({
    required this.id,
    required this.descricao,
    required this.createdAt,
    required this.idUsuario,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'descricao': descricao,
      'createdAt': createdAt.toIso8601String(),
      'idUsuario': idUsuario,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      descricao: map['descricao'],
      createdAt: DateTime.parse(map['createdAt']),
      idUsuario: map['idUsuario'],
    );
  }
}
