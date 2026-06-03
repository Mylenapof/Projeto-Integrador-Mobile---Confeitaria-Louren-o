import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';

// Screens
import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/cardapio/cardapio_screen.dart';
import 'screens/encomendas/encomendas_screen.dart';
import 'screens/fidelidade/fidelidade_screen.dart';
import 'screens/contato/contato_screen.dart';
import 'screens/carrinho/carrinho_screen.dart';

class LourencoApp extends StatelessWidget {
  const LourencoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Lourenço Confeitaria',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    // Splash
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    // Auth
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),

    // Home
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),

    // Cardápio
    GoRoute(
      path: AppRoutes.cardapio,
      builder: (context, state) => const CardapioScreen(),
    ),

    // Encomendas
    GoRoute(
      path: AppRoutes.encomendas,
      builder: (context, state) => const EncomendasScreen(),
    ),

    // Fidelidade
    GoRoute(
      path: AppRoutes.fidelidade,
      builder: (context, state) => const FidelidadeScreen(),
    ),

    // Contato
    GoRoute(
      path: AppRoutes.contato,
      builder: (context, state) => const ContatoScreen(),
    ),

    // Carrinho
    GoRoute(
      path: AppRoutes.carrinho,
      builder: (context, state) => const CarrinhoScreen(),
    ),
  ],

  // Página de erro — rota não encontrada
  errorBuilder: (context, state) => Scaffold(
    backgroundColor: const Color(0xFFFBEAF0),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Color(0xFFB5185A)),
          const SizedBox(height: 16),
          const Text(
            'Página não encontrada',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFFB5185A),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: const Text('Voltar ao início'),
          ),
        ],
      ),
    ),
  ),
);
