import 'package:flutter/material.dart';

import '../models/registre.dart';
import '../styles/app_styles.dart';

// Etiqueta en forma de pastilla. Una sola peça per a tota l'app:
// l'estat dels registres (A02 i A05) i l'esterilització (A02).
class Etiqueta extends StatelessWidget {
  const Etiqueta({
    super.key,
    required this.text,
    required this.color,
    this.fons,
  });

  final String text;
  final Color color; // color del text
  final Color? fons; // si no se'n passa cap, el mateix color molt suau

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fons ?? color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

// Color de cada estat d'un registre
Color colorEstat(EstatRegistre estat) => switch (estat) {
  EstatRegistre.alDia => AppStyles.ok,
  EstatRegistre.tocaAviat => AppStyles.avis,
  EstatRegistre.vencut => AppStyles.error,
};
