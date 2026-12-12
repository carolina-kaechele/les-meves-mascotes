import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/mascota.dart';
import '../models/usuari.dart';
import '../services/auth_service.dart';
import '../services/mascota_service.dart';
import '../services/usuari_service.dart';
import '../styles/app_styles.dart';
import '../widgets/mascota_card.dart';
import '../widgets/contingut_centrat.dart';
import 'fitxa_mascota_screen.dart';
import 'nova_mascota_screen.dart';
import '../l10n/l10n.dart';
import '../models/idioma.dart';

// A02 · Inici
class IniciScreen extends StatefulWidget {
  const IniciScreen({super.key});

  @override
  State<IniciScreen> createState() => _IniciScreenState();
}

class _IniciScreenState extends State<IniciScreen> {
  late final Future<Usuari?> _perfil;
  late final Stream<List<Mascota>> _mascotes;

  @override
  void initState() {
    super.initState();
    // Serveis que dona el Provider de main.dart
    final uid = context.read<AuthService>().usuariActual!.uid;
    _perfil = context.read<UsuariService>().llegirPerfil(uid);
    _mascotes = context.read<MascotaService>().llegirMascotes(uid);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.nomApp),
        actions: [
          // Botó d'idioma: mostra l'idioma al qual es canvia (ES o CA)
          Tooltip(
            message: l.canviarIdioma,
            child: TextButton.icon(
              onPressed: () => context.read<Idioma>().alternar(),
              icon: const Icon(Icons.language, size: 20),
              label: Text(
                l.altreIdiomaCurt,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: l.tancarSessio,
            onPressed: () => context.read<AuthService>().tancarSessio(),
          ),
        ],
      ),
      body: ContingutCentrat(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              child: FutureBuilder<Usuari?>(
                future: _perfil,
                builder: (context, snapshot) {
                  final nom = snapshot.data?.nom;
                  // Compte creat fa menys de 10 minuts → primera vegada
                  final dataAlta = snapshot.data?.dataAlta;
                  final esNou =
                      dataAlta != null &&
                      DateTime.now().difference(dataAlta).inMinutes < 10;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        esNou ? l.benvingut : l.benvingutDeNou,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(letterSpacing: 1.2),
                      ),
                      Text(
                        nom == null ? l.hola : l.holaNom(nom),
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  );
                },
              ),
            ),
            Expanded(
              child: StreamBuilder<List<Mascota>>(
                stream: _mascotes,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text(l.errorCarregarMascotes));
                  }

                  final mascotes = snapshot.data ?? [];

                  // Estat buit
                  if (mascotes.isEmpty) {
                    return Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(AppStyles.spaceL),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 56,
                              backgroundColor: AppStyles.primary.withValues(
                                alpha: 0.1,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(AppStyles.spaceM),
                                child: Image.asset('assets/images/logo.png'),
                              ),
                            ),
                            const SizedBox(height: AppStyles.spaceL),
                            Text(
                              l.senseMascotesTitol,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppStyles.spaceS),
                            Text(
                              l.senseMascotesText,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppStyles.spaceL),
                            FilledButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const NovaMascotaScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.add),
                              label: Text(l.afegeixPrimeraMascota),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  // Llista de mascotes + botó per afegir-ne més
                  return Stack(
                    children: [
                      ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          AppStyles.spaceM,
                          AppStyles.spaceM,
                          AppStyles.spaceM,
                          96, // espai perquè el botó no tapi l'última targeta
                        ),
                        itemCount: mascotes.length,
                        itemBuilder: (context, i) {
                          final mascota = mascotes[i];
                          return MascotaCard(
                            // key: cada targeta té el seu propi State (el de la seva mascota)
                            key: ValueKey(mascota.id),
                            mascota: mascota,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      FitxaMascotaScreen(mascotaId: mascota.id),
                                ),
                              );
                            },
                          );
                        },
                      ),
                      Positioned(
                        right: AppStyles.spaceM,
                        bottom: AppStyles.spaceM,
                        child: FloatingActionButton.extended(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NovaMascotaScreen(
                                  numMascotes: mascotes.length,
                                ),
                              ),
                            );
                          },
                          backgroundColor: AppStyles.primary,
                          foregroundColor: Colors.white,
                          icon: const Icon(Icons.add),
                          label: Text(l.afegirMascota),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
