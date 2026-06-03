import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../widgets/side_menu.dart';
import '../../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Dados mockados — substituídos pelo SQLite na Fase 3
  static const _destaques = [
    {'nome': 'Cupcakes Artesanais', 'desc': 'Deliciosos cupcakes decorados',   'preco': 12.90},
    {'nome': 'Bolos de Chocolate',  'desc': 'Bolos irresistíveis de chocolate', 'preco': 89.90},
    {'nome': 'Macarons',            'desc': 'Franceses e coloridos',            'preco': 8.90},
    {'nome': 'Tortas de Frutas',    'desc': 'Com frutas frescas selecionadas',  'preco': 65.90},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primary),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.cake_outlined, size: 20, color: AppColors.surface),
            ),
            const SizedBox(width: 8),
            const Text(
              'Lourenço',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
            onPressed: () => context.go(AppRoutes.carrinho),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner boas-vindas
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surfacePink,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bem-vindo à\n${AppStrings.appName}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.appSlogan,
                    style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => context.go(AppRoutes.cardapio),
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text(AppStrings.verCardapio),
                  ),
                ],
              ),
            ),

            // Título destaques
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                AppStrings.destaques,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Grid de destaques
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemCount: _destaques.length,
                itemBuilder: (context, i) => ProductCard(
                  nome: _destaques[i]['nome'] as String,
                  descricao: _destaques[i]['desc'] as String,
                  preco: _destaques[i]['preco'] as double,
                  onVerDetalhes: () => context.go(AppRoutes.cardapio),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
//Tela inicial com banner de boas-vindas, destaques em grid e o menu lateral (drawer). Dados mockados por enquanto.