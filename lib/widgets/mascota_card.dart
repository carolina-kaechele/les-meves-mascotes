import 'package:flutter/material.dart';

import '../models/mascota.dart';
import '../styles/app_styles.dart';
import 'estat_mascota.dart';
import 'etiqueta.dart';
import 'foto_mascota.dart';
import '../l10n/l10n.dart';

// Targeta d'una mascota per a la llista de la A02 (disseny de Stitch)
class MascotaCard extends StatelessWidget {
  const MascotaCard({super.key, required this.mascota, required this.onTap});

  final Mascota mascota;
  final VoidCallback onTap;

  // «Raça · Espècie · edat», només amb les dades que hi hagi
  String _detall(AppLocalizations l) {
    final parts = <String>[
      if (mascota.raca != null) mascota.raca!,
      textEspecie(l, mascota.especie),
      if (mascota.dataNaixement != null) textEdat(l, mascota.dataNaixement!),
    ];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final color = Color(mascota.color);

    return Card(
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: AppStyles.spaceM),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppStyles.radius),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(height: 6, color: color), // franja de color
            Padding(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              child: Row(
                children: [
                  // Foto de la mascota (o la petjada si no en té)
                  FotoMascota(rutaFoto: mascota.rutaFoto, color: color),
                  const SizedBox(width: AppStyles.spaceM),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                mascota.nom,
                                overflow: TextOverflow.ellipsis,
                                style: AppStyles.titol.copyWith(fontSize: 20),
                              ),
                            ),
                            if (mascota.esterilitzat)
                              Etiqueta(
                                text: textEsterilitzat(context.l, mascota.sexe),
                                color: AppStyles.ink,
                                fons: AppStyles.pink.withValues(alpha: 0.3),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppStyles.spaceXS),
                        Text(
                          _detall(context.l),
                          style: const TextStyle(color: AppStyles.ink),
                        ),
                        const SizedBox(height: AppStyles.spaceS),
                        EstatMascota(mascotaId: mascota.id),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppStyles.spaceS),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppStyles.ink.withValues(alpha: 0.06),
                    child: const Icon(
                      Icons.chevron_right,
                      color: AppStyles.ink,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Etiqueta rosa petita, com «Esterilitzada» al disseny
