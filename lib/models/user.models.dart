/// Modelo que representa um usuário no sistema.
/// 
/// Contém dados básicos como [id], [name], [email] e [password].
class User {
  String? id;       // Identificador único do usuário
  String? name;     // Nome do usuário
  String? email;    // Email do usuário (usado no login/autenticação)
  String? password; // Senha do usuário (⚠️ evitar salvar em texto puro)

  /// Construtor da classe [User].
  User({this.id, this.name, this.email, this.password});

  /// Cria uma instância de [User] a partir de um JSON.
  /// 
  /// Muito útil quando os dados vêm de uma API ou banco de dados.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
    );
  }

  /// Converte a instância de [User] em um mapa JSON.
  /// 
  /// Útil para salvar os dados em APIs, banco de dados
  /// ou persistência local.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
    };
  }
}
