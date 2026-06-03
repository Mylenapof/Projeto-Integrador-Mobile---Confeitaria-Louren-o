import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_routes.dart';
import '../../providers/points_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/side_menu.dart';

class FidelidadeScreen extends ConsumerWidget {
  const FidelidadeScreen({super.key});

  static const _recompensas = [
    {'pontos': 50,  'descricao': '5% OFF',          'meta': 50},
    {'pontos': 100, 'descricao': 'Cupcake grátis',   'meta': 100},
    {'pontos': 200, 'descricao': '15% OFF em bolos', 'meta': 200},
    {'pontos': 300, 'descricao': 'Bolo grátis',      'meta': 300},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user   = ref.watch(authProvider);
    final points = ref.watch(pointsProvider);

    final pontos = points?.pontos ?? 0;
    // Próxima meta
    final proxima = _recompensas.firstWhere(
      (r) => (r['meta'] as int) > pontos,
      orElse: () => _recompensas.last,
    );
    final meta   = proxima['meta'] as int;
    final faltam = (meta - pontos).clamp(0, meta);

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
        title: const Text('Lourenço',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
      ),
      body: user == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star_outline, size: 64, color: AppColors.primaryLight),
                  const SizedBox(height: 16),
                  const Text('Faça login para ver seus pontos',
                    style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => context.go(AppRoutes.login),
                    child: const Text('Fazer Login'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(AppStrings.sweetPoints,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  const SizedBox(height: 4),
                  const Text('Ganhe pontos a cada pedido e troque por recompensas especiais',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                  const SizedBox(height: 20),

                  // Card de pontos
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.surfacePink),
                    ),
                    child: Column(
                      children: [
                        Row(children: [
                          const Icon(Icons.star, color: AppColors.primary, size: 22),
                          const SizedBox(width: 8),
                          Text(AppStrings.seusPortos,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                        ]),
                        const SizedBox(height: 16),
                        Text('$pontos',
                          style: const TextStyle(fontSize: 52, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        const Text('pontos acumulados',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        const SizedBox(height: 16),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                            children: [
                              const TextSpan(text: 'Faltam '),
                              TextSpan(text: '$faltam pontos',
                                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                              TextSpan(text: ' para: ${proxima['descricao']}'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: meta > 0 ? (pontos / meta).clamp(0.0, 1.0) : 0,
                            minHeight: 10,
                            backgroundColor: AppColors.surfacePink,
                            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('$pontos / $meta pontos',
                          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(AppStrings.recompensas,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1,
                    ),
                    itemCount: _recompensas.length,
                    itemBuilder: (context, i) {
                      final r = _recompensas[i];
                      final disponivel = pontos >= (r['meta'] as int);
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: disponivel ? AppColors.surfacePink : AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: disponivel ? AppColors.primaryLight : AppColors.surfacePink,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star,
                              color: disponivel ? AppColors.primary : AppColors.textHint, size: 28),
                            const SizedBox(height: 6),
                            Text('${r['pontos']} pontos',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                                color: disponivel ? AppColors.primary : AppColors.textHint)),
                            const SizedBox(height: 4),
                            Text(r['descricao'] as String,
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                                color: disponivel ? AppColors.textPrimary : AppColors.textHint),
                              textAlign: TextAlign.center),
                            if (disponivel) ...[
                              const SizedBox(height: 8),
                              GestureDetector(
                                onTap: () => ref.read(pointsProvider.notifier)
                                    .resgatarPontos(r['pontos'] as int),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text('Resgatar',
                                    style: TextStyle(color: AppColors.surface, fontSize: 11)),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
//Sweet Points com barra de progresso e cards de recompensas — igual ao protótipo.