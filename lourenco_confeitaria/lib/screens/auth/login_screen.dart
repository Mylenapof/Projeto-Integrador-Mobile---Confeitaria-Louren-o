import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';

// Trocar StatefulWidget por ConsumerStatefulWidget
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _emailController    = TextEditingController();
  final _senhaController    = TextEditingController();
  final _nomeController     = TextEditingController();
  final _emailCadController = TextEditingController();
  final _senhaCadController = TextEditingController();
  bool _senhaVisivel  = false;
  bool _carregando    = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _senhaController.dispose();
    _nomeController.dispose();
    _emailCadController.dispose();
    _senhaCadController.dispose();
    super.dispose();
  }

  // ── Login real ────────────────────────────────────────────
  Future<void> _fazerLogin() async {
    setState(() => _carregando = true);
    final erro = await ref.read(authProvider.notifier).login(
      _emailController.text.trim(),
      _senhaController.text,
    );
    setState(() => _carregando = false);
    if (!mounted) return;
    if (erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erro), backgroundColor: AppColors.error),
      );
    } else {
      context.go(AppRoutes.home);
    }
  }

  // ── Cadastro real ─────────────────────────────────────────
  Future<void> _fazerCadastro() async {
    setState(() => _carregando = true);
    final erro = await ref.read(authProvider.notifier).cadastrar(
      _nomeController.text.trim(),
      _emailCadController.text.trim(),
      _senhaCadController.text,
    );
    setState(() => _carregando = false);
    if (!mounted) return;
    if (erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erro), backgroundColor: AppColors.error),
      );
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(AppStrings.appName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Minha Conta',
              style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Faça login ou crie sua conta',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),

            // Abas
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfacePink,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(30),
                ),
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: AppStrings.login),
                  Tab(text: AppStrings.cadastro),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildLogin(), _buildCadastro()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogin() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfacePink),
        ),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: AppStrings.email,
                prefixIcon: Icon(Icons.mail_outline, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _senhaController,
              obscureText: !_senhaVisivel,
              decoration: InputDecoration(
                labelText: AppStrings.senha,
                prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                suffixIcon: IconButton(
                  icon: Icon(
                    _senhaVisivel ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.primary,
                  ),
                  onPressed: () => setState(() => _senhaVisivel = !_senhaVisivel),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _carregando
                ? const CircularProgressIndicator(color: AppColors.primary)
                : ElevatedButton(
                    onPressed: _fazerLogin,
                    child: const Text(AppStrings.entrar),
                  ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {},
              child: const Text(
                '${AppStrings.esqueceuSenha} ${AppStrings.recuperar}',
                style: TextStyle(color: AppColors.primary, fontSize: 13),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text(AppStrings.semLogin),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCadastro() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfacePink),
        ),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome completo',
                prefixIcon: Icon(Icons.person_outline, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailCadController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: AppStrings.email,
                prefixIcon: Icon(Icons.mail_outline, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _senhaCadController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: AppStrings.senha,
                prefixIcon: Icon(Icons.lock_outline, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 24),
            _carregando
                ? const CircularProgressIndicator(color: AppColors.primary)
                : ElevatedButton(
                    onPressed: _fazerCadastro,
                    child: const Text('Criar conta'),
                  ),
          ],
        ),
      ),
    );
  }
}
//Login e cadastro em abas, exatamente como no protótipo. Por enquanto navega direto para home sem validar — o SQLite virá na Fase 3.