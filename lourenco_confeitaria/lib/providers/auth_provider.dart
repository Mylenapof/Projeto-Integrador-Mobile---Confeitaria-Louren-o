import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/user.dart';
import '../data/repositories/user_repository.dart';

class AuthNotifier extends StateNotifier<UserModel?> {
  final UserRepository _repo;
  AuthNotifier(this._repo) : super(null) { _carregarSessao(); }

  Future<void> _carregarSessao() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('user_id');
    if (id != null) state = await _repo.buscarPorId(id);
  }

  Future<String?> login(String email, String senha) async {
    if (email.isEmpty || senha.isEmpty) return 'Preencha todos os campos';
    final user = await _repo.login(email, senha);
    if (user == null) return 'E-mail ou senha incorretos';
    state = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_id', user.id!);
    return null;
  }

  Future<String?> cadastrar(String nome, String email, String senha) async {
    if (nome.isEmpty || email.isEmpty || senha.isEmpty) return 'Preencha todos os campos';
    if (senha.length < 6) return 'Senha deve ter ao menos 6 caracteres';
    final existe = await _repo.emailExiste(email);
    if (existe) return 'E-mail já cadastrado';
    final id = await _repo.inserir(UserModel(
      nome: nome, email: email, senha: senha,
      criadoEm: DateTime.now().toIso8601String(),
    ));
    state = await _repo.buscarPorId(id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_id', state!.id!);
    return null;
  }

  Future<void> logout() async {
    state = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, UserModel?>(
  (ref) => AuthNotifier(UserRepository()),
);