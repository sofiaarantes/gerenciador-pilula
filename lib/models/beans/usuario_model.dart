class Usuario {
  final int? idUsuario; // Defina como nullable
  final String nome;
  final String senha;
  final String email;
  final int idCustomizacao;

  Usuario({
    this.idUsuario, // Não passamos o ID ao criar
    required this.nome,
    required this.senha,
    required this.email,
    required this.idCustomizacao,
  });

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'senha': senha,
      'email': email,
      'idCustomizacao': idCustomizacao,
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      idUsuario: map['idUsuario'], // O ID será recuperado automaticamente
      nome: map['nome'],
      senha: map['senha'],
      email: map['email'],
      idCustomizacao: map['idCustomizacao'],
    );
  }
}
