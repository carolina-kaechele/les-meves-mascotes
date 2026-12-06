import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/registre.dart';
import '../services/auth_service.dart';
import '../services/registre_service.dart';
import 'etiqueta.dart';
import '../l10n/l10n.dart';

// Etiqueta «Tot al dia / Toca aviat / Vençut» d'una mascota (A02)
class EstatMascota extends StatefulWidget {
  const EstatMascota({super.key, required this.mascotaId});

  final String mascotaId;

  @override
  State<EstatMascota> createState() => _EstatMascotaState();
}

class _EstatMascotaState extends State<EstatMascota> {
  late final Stream<List<Registre>> _registres;

  @override
  void initState() {
    super.initState();
    final uid = context.read<AuthService>().usuariActual!.uid;
    _registres = context.read<RegistreService>().llegirRegistres(
      uid,
      widget.mascotaId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Registre>>(
      stream: _registres,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();
        final estat = estatMascota(snapshot.data!);
        if (estat == null) return const SizedBox.shrink();

        // Registres que tenen aquest estat (el més urgent primer)
        final afectats =
            snapshot.data!.where((r) => estatRegistre(r) == estat).toList()
              ..sort((a, b) => a.properaDosi!.compareTo(b.properaDosi!));
        final primer = afectats.first;
        final mes = afectats.length > 1 ? ' +${afectats.length - 1}' : '';
        final dia =
            '${primer.properaDosi!.day.toString().padLeft(2, '0')}/'
            '${primer.properaDosi!.month.toString().padLeft(2, '0')}';

        final text = switch (estat) {
          EstatRegistre.alDia => context.l.estatTotAlDia,
          EstatRegistre.tocaAviat =>
            '${context.l.estatTocaAviat}: ${primer.nom} ($dia)$mes',
          EstatRegistre.vencut => '${context.l.estatVencut}: ${primer.nom}$mes',
        };
        return Etiqueta(text: text, color: colorEstat(estat));
      },
    );
  }
}
