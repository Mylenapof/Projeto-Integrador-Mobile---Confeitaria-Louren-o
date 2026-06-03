class UserModel {
  final int? id;
  final String nome;
  final String email;
  final String senha;
  final String criadoEm;

  UserModel({this.id, required this.nome, required this.email, required this.senha, required this.criadoEm});

  Map<String, dynamic> toMap() => {'id':id,'nome':nome,'email':email,'senha':senha,'criado_em':criadoEm};

  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
    id: m['id'], nome: m['nome'], email: m['email'], senha: m['senha'], criadoEm: m['criado_em'],
  );
}