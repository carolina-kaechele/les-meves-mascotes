import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/mascota.dart';
import '../services/auth_service.dart';
import '../services/mascota_service.dart';
import '../styles/app_styles.dart';
import '../widgets/foto_mascota.dart';
import '../widgets/contingut_centrat.dart';
import 'historial_screen.dart';
import 'nou_registre_screen.dart';
import 'nova_mascota_screen.dart';
import '../l10n/l10n.dart';

// A04 · Fitxa de la mascota
class FitxaMascotaScreen extends StatefulWidget {
  const FitxaMascotaScreen({super.key, required this.mascotaId});

  final String mascotaId;

  @override
  State<FitxaMascotaScreen> createState() => _FitxaMascotaScreenState();
}

class _FitxaMascotaScreenState extends State<FitxaMascotaScreen> {
  late final Stream<Mascota?> _mascota;

  @override
  void initState() {
    super.initState();
    final uid = context.read<AuthService>().usuariActual!.uid;
    _mascota = context.read<MascotaService>().llegirMascota(
      uid,
      widget.mascotaId,
    );
  }

  String _data(DateTime? d) => d == null
      ? '—'
      : '${d.day.toString().padLeft(2, '0')}/'
            '${d.month.toString().padLeft(2, '0')}/${d.year}';

  String _textNascut(AppLocalizations l, Sexe? sexe, String data) =>
      switch (sexe) {
        Sexe.mascle => l.nascutMascle(data),
        Sexe.femella => l.nascutFemella(data),
        null => l.nascutSenseSexe(data),
      };

  Future<void> _esborrar(Mascota m) async {
    // Els serveis es llegeixen abans de cap await
    final uid = context.read<AuthService>().usuariActual!.uid;
    final mascotes = context.read<MascotaService>();
    final l = context.l;
    final confirmat = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.esborrarMascotaTitol),
        content: Text(l.esborrarMascotaPregunta(m.nom)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancellar),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppStyles.error),
            child: Text(l.esborrar),
          ),
        ],
      ),
    );
    if (confirmat != true) return;

    try {
      await mascotes.esborrarMascota(uid, m.id);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.errorEsborrarMascota)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return StreamBuilder<Mascota?>(
      stream: _mascota,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(body: Center(child: Text(l.errorCarregarFitxa)));
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final m = snapshot.data!;
        return Scaffold(
          appBar: AppBar(
            title: Text(m.nom),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                tooltip: l.editar,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NovaMascotaScreen(mascota: m),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: l.esborrar,
                onPressed: () => _esborrar(m),
              ),
            ],
          ),
          body: ContingutCentrat(
            child: ListView(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              children: [
                // Capçalera amb la foto (o la petjada si no en té)
                FotoMascota(
                  rutaFoto: m.rutaFoto,
                  color: Color(m.color),
                  amplada: double.infinity,
                  alcada: 180,
                  midaIcona: 72,
                ),
                // Targeta principal, muntada sobre la capçalera
                Transform.translate(
                  offset: const Offset(0, -28),
                  child: Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppStyles.spaceS,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppStyles.radius),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppStyles.spaceM),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.nom,
                            style: AppStyles.titol.copyWith(fontSize: 32),
                          ),
                          const SizedBox(height: AppStyles.spaceXS),
                          Text(
                            [
                              textEspecie(l, m.especie),
                              if (m.raca != null) m.raca!,
                              if (m.dataNaixement != null)
                                textEdat(l, m.dataNaixement!),
                            ].join(' · '),
                          ),
                          if (m.dataNaixement != null)
                            Text(
                              _textNascut(l, m.sexe, _data(m.dataNaixement)),
                              style: TextStyle(
                                fontSize: 13,
                                color: AppStyles.ink.withValues(alpha: 0.6),
                              ),
                            ),
                          if (m.esterilitzat) ...[
                            const SizedBox(height: AppStyles.spaceS),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppStyles.blue.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline,
                                    size: 16,
                                    color: AppStyles.ink,
                                  ),
                                  const SizedBox(width: AppStyles.spaceXS),
                                  Text(
                                    textEsterilitzat(l, m.sexe),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: AppStyles.spaceM),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: AppStyles.ink.withValues(
                                      alpha: 0.06,
                                    ),
                                    side: BorderSide.none,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => HistorialScreen(
                                          mascotaId: m.id,
                                          nomMascota: m.nom,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.menu_book_outlined),
                                  label: Text(l.historial),
                                ),
                              ),
                              const SizedBox(width: AppStyles.spaceS),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            NouRegistreScreen(mascotaId: m.id),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.add),
                                  label: Text(l.nouRegistre),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Dades de la 2.1 que no surten a Stitch
                // (també es puja, perquè no quedi un forat entre les targetes)
                Transform.translate(
                  offset: const Offset(0, -16),
                  child: Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppStyles.spaceS,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppStyles.radius),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.wc),
                          title: Text(l.campSexe),
                          subtitle: Text(switch (m.sexe) {
                            Sexe.mascle => l.sexeMascle,
                            Sexe.femella => l.sexeFemella,
                            null => '—',
                          }),
                        ),
                        ListTile(
                          leading: const Icon(Icons.monitor_weight_outlined),
                          title: Text(l.campPes),
                          subtitle: Text(
                            m.pes == null
                                ? '—'
                                : '${m.pes!.toString().replaceAll('.', ',')} kg',
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.memory),
                          title: Text(l.campXip),
                          subtitle: Text(m.numXip ?? '—'),
                        ),
                        // Només si hi ha data (si no, sortia «—»)
                        if (m.esterilitzat && m.dataEsterilitzacio != null)
                          ListTile(
                            leading: const Icon(Icons.event_available),
                            title: Text(l.campDataEsterilitzacio),
                            subtitle: Text(_data(m.dataEsterilitzacio)),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
