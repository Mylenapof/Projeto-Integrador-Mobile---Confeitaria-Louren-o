import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    // Verifica login após splash
    Future.delayed(const Duration(milliseconds: 2500), () {

      if (!mounted) return;

      final user = ref.read(authProvider);

      // Se estiver logado vai para home
      // Senão vai para login
      context.go(
        user != null
            ? AppRoutes.home
            : AppRoutes.login,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: FadeTransition(
        opacity: _fadeAnim,

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              // Logo
              Container(
                width: 120,
                height: 120,

                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: const Icon(
                  Icons.cake_outlined,
                  size: 64,
                  color: AppColors.surface,
                ),
              ),

              const SizedBox(height: 24),

              // Nome
              Text(
                AppStrings.appName,

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),

                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // Slogan
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),

                child: Text(
                  AppStrings.appSlogan,

                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),

                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 48),

              // Loading
              const CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//Exibe o logo por 2 segundos e navega automaticamente para a tela de login — igual ao protótipo (Tela 1).
//Quando tiver a imagem real do logo, substitua o Container com o Icon por: Image.asset('assets/images/logo.png', width: 120)