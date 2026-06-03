import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_routes.dart';
import '../core/constants/app_strings.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.toString();

    return Drawer(
      backgroundColor: AppColors.surface,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 52, 16, 16),
            color: AppColors.surface,
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.cake_outlined, color: AppColors.surface),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Lourenço',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.primary),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Itens do menu
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _MenuItem(
                  label: AppStrings.navHome,
                  icon: Icons.home_outlined,
                  route: AppRoutes.home,
                  current: currentRoute,
                ),
                _MenuItem(
                  label: AppStrings.navCardapio,
                  icon: Icons.restaurant_menu_outlined,
                  route: AppRoutes.cardapio,
                  current: currentRoute,
                ),
                _MenuItem(
                  label: AppStrings.navEncomendas,
                  icon: Icons.inventory_2_outlined,
                  route: AppRoutes.encomendas,
                  current: currentRoute,
                ),
                _MenuItem(
                  label: AppStrings.navFidelidade,
                  icon: Icons.star_outline,
                  route: AppRoutes.fidelidade,
                  current: currentRoute,
                ),
                _MenuItem(
                  label: AppStrings.navContato,
                  icon: Icons.phone_outlined,
                  route: AppRoutes.contato,
                  current: currentRoute,
                ),
                _MenuItem(
                  label: AppStrings.navConta,
                  icon: Icons.person_outline,
                  route: AppRoutes.login,
                  current: currentRoute,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final String route;
  final String current;

  const _MenuItem({
    required this.label,
    required this.icon,
    required this.route,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = current == route;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: isActive ? AppColors.surface : AppColors.textSecondary),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.surface : AppColors.textPrimary,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          context.go(route);
        },
      ),
    );
  }
}