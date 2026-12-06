import 'package:cloud_firestore/cloud_firestore.dart';

import '../l10n/app_localizations.dart';

enum Especie { gos, gat, altres }

enum Sexe { mascle, femella }

class Mascota {
  final String id;
  final String nom;
  final Especie especie;
  final String? raca;
  final Sexe? sexe;
  final DateTime? dataNaixement;
  final double? pes; // kg
  final String? numXip; // 15 xifres
  final bool esterilitzat;
  final DateTime? dataEsterilitzacio;
  final String? rutaFoto; // fitxer al mòbil
  final int color; // un dels colors d'AppStyles.petColors

  const Mascota({
    required this.id,
    required this.nom,
    required this.especie,
    this.raca,
    this.sexe,
    this.dataNaixement,
    this.pes,
    this.numXip,
    this.esterilitzat = false,
    this.dataEsterilitzacio,
    this.rutaFoto,
    required this.color,
  });

  // Firestore -> objecte Mascota
  factory Mascota.fromFirestore(String id, Map<String, dynamic> data) {
    return Mascota(
      id: id,
      nom: data['nom'] as String,
      especie: Especie.values.byName(data['especie'] as String),
      raca: data['raca'] as String?,
      sexe: data['sexe'] == null
          ? null
          : Sexe.values.byName(data['sexe'] as String),
      dataNaixement: (data['dataNaixement'] as Timestamp?)?.toDate(),
      pes: (data['pes'] as num?)?.toDouble(),
      numXip: data['numXip'] as String?,
      esterilitzat: data['esterilitzat'] as bool? ?? false,
      dataEsterilitzacio: (data['dataEsterilitzacio'] as Timestamp?)?.toDate(),
      rutaFoto: data['rutaFoto'] as String?,
      color: data['color'] as int,
    );
  }

  // Objecte Mascota -> Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'nom': nom,
      'especie': especie.name,
      'raca': raca,
      'sexe': sexe?.name,
      'dataNaixement': dataNaixement != null
          ? Timestamp.fromDate(dataNaixement!)
          : null,
      'pes': pes,
      'numXip': numXip,
      'esterilitzat': esterilitzat,
      'dataEsterilitzacio': dataEsterilitzacio != null
          ? Timestamp.fromDate(dataEsterilitzacio!)
          : null,
      'rutaFoto': rutaFoto,
      'color': color,
    };
  }
}

// Text segons el sexe: «Esterilitzat», «Esterilitzada» o «Esterilitzat/da»
String textEsterilitzat(AppLocalizations l, Sexe? sexe) => switch (sexe) {
  Sexe.mascle => l.esterilitzatMascle,
  Sexe.femella => l.esterilitzatFemella,
  null => l.esterilitzatSenseSexe,
};

// Text de l'espècie en l'idioma de l'app
String textEspecie(AppLocalizations l, Especie especie) => switch (especie) {
  Especie.gos => l.especieGos,
  Especie.gat => l.especieGat,
  Especie.altres => l.especieAltres,
};

// Edat en anys i mesos, p. ex. «2 anys i 3 mesos» (plurals a l'ARB)
String textEdat(AppLocalizations l, DateTime naixement) {
  final avui = DateTime.now();
  var mesos = (avui.year - naixement.year) * 12 + avui.month - naixement.month;
  if (avui.day < naixement.day) mesos--; // encara no ha fet el mes
  final anys = mesos ~/ 12;
  final resta = mesos % 12;

  if (anys == 0 && resta == 0) return l.edatMenysDunMes;
  if (anys == 0) return l.edatMesos(resta);
  if (resta == 0) return l.edatAnys(anys);
  return l.edatAnysIMesos(l.edatAnys(anys), l.edatMesos(resta));
}
