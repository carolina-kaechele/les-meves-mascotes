import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../styles/app_styles.dart';

// A00 · Splash: es veu mentre la porta de sessió espera la resposta de Firebase
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),
            // Logo dins d'una targeta blanca amb ombra lila (disseny de Stitch)
            Container(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: AppStyles.primary.withValues(alpha: 0.15),
                    blurRadius: 32,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Image.asset('assets/images/logo.png', height: 88),
            ),
            const SizedBox(height: AppStyles.spaceL),
            Text(
              l.nomApp,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppStyles.spaceS),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppStyles.spaceXL,
              ),
              child: Text(
                l.lema,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppStyles.ink, fontSize: 16),
              ),
            ),
            const Spacer(flex: 3),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
            const SizedBox(height: AppStyles.spaceM),
            Text(
              l.carregant.toUpperCase(),
              style: const TextStyle(
                color: AppStyles.ink,
                fontSize: 12,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: AppStyles.spaceXL),
          ],
        ),
      ),
    );
  }
}
