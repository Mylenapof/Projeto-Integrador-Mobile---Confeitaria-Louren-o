import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../widgets/side_menu.dart';

class ContatoScreen extends StatelessWidget {
  const ContatoScreen({super.key});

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
        title: const Text(
          'Lourenço',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppStrings.contato,
              style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 20),

            _ContatoTile(
              icon: Icons.phone_outlined,
              titulo: AppStrings.telefone,
              subtitulo: '(11) 98765-4321',
              onTap: () => _launch('tel:+5511987654321'),
            ),
            _ContatoTile(
              icon: Icons.mail_outline,
              titulo: AppStrings.email,
              subtitulo: 'contato@lourenco.com.br',
              onTap: () => _launch('mailto:contato@lourenco.com.br'),
            ),
            _ContatoTile(
              icon: Icons.location_on_outlined,
              titulo: AppStrings.endereco,
              subtitulo: 'Rua das Flores, 123 - São Paulo, SP',
              onTap: () => _launch(
                'https://maps.google.com/?q=Rua+das+Flores+123+São+Paulo',
              ),
            ),
            _ContatoTile(
              icon: Icons.camera_alt_outlined,
              titulo: 'Instagram',
              subtitulo: '@lourencoconfeitaria',
              onTap: () => _launch('https://instagram.com/lourencoconfeitaria'),
            ),
            _ContatoTile(
              icon: Icons.chat_outlined,
              titulo: 'WhatsApp',
              subtitulo: '(11) 98765-4321',
              onTap: () => _launch('https://wa.me/5511987654321'),
            ),

            const SizedBox(height: 32),
            const Center(
              child: Text(
                '© 2026 Lourenço Confeitaria.\nTodos os direitos reservados.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.textHint),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }
}

class _ContatoTile extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _ContatoTile({
    required this.icon,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.surfacePink),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfacePink,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(subtitulo,
                  style: const TextStyle(
                    fontSize: 13, color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
//Telefone, e-mail, endereço e redes sociais com links clicáveis — usa o url_launcher.