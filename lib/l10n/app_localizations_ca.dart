// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get nomApp => 'Les meves mascotes';

  @override
  String get errorDesarPerfil =>
      'El compte s\'ha creat, però no s\'ha pogut desar el perfil.';

  @override
  String get recuperarEscriuCorreu =>
      'Escriu el teu correu a dalt i torna a tocar l\'enllaç.';

  @override
  String get recuperarEnviat =>
      'Si hi ha un compte amb aquest correu, t\'hem enviat un enllaç.';

  @override
  String get lema => 'La cartilla de salut digital per a les teves mascotes';

  @override
  String get carregant => 'Carregant';

  @override
  String get campNom => 'Nom';

  @override
  String get pistaNom => 'Com et dius?';

  @override
  String get errorNomBuit => 'Escriu el teu nom';

  @override
  String get campCorreu => 'Correu electrònic';

  @override
  String get pistaCorreu => 'hola@exemple.cat';

  @override
  String get errorCorreuBuit => 'Escriu el teu correu';

  @override
  String get errorCorreuNoValid => 'El correu no és vàlid';

  @override
  String get campContrasenya => 'Contrasenya';

  @override
  String get pistaContrasenya => 'Escriu la contrasenya';

  @override
  String get mostrarContrasenya => 'Mostrar la contrasenya';

  @override
  String get amagarContrasenya => 'Amagar la contrasenya';

  @override
  String get errorContrasenyaCurta => 'Mínim 6 caràcters';

  @override
  String get campRepetirContrasenya => 'Repeteix la contrasenya';

  @override
  String get pistaRepetirContrasenya => 'Torna a escriure-la';

  @override
  String get errorContrasenyesDiferents => 'Les contrasenyes no coincideixen';

  @override
  String get crearCompte => 'Crear compte';

  @override
  String get entrar => 'Entrar';

  @override
  String get oblidatContrasenya => 'Has oblidat la contrasenya?';

  @override
  String get protegimDades =>
      'Protegim les dades clíniques de les teves mascotes';

  @override
  String get iniciarSessio => 'Iniciar sessió';

  @override
  String get authCorreuNoValid => 'El correu no és vàlid.';

  @override
  String get authCredencials => 'El correu o la contrasenya no són correctes.';

  @override
  String get authCorreuEnUs => 'Ja hi ha un compte amb aquest correu.';

  @override
  String get authContrasenyaFeble =>
      'La contrasenya ha de tenir almenys 6 caràcters.';

  @override
  String get authMassaIntents =>
      'Massa intents. Torna-ho a provar d\'aquí a una estona.';

  @override
  String get authSenseConnexio => 'No hi ha connexió a internet.';

  @override
  String get authErrorGeneric => 'Hi ha hagut un error. Torna-ho a provar.';

  @override
  String get esterilitzatMascle => 'Esterilitzat';

  @override
  String get esterilitzatFemella => 'Esterilitzada';

  @override
  String get esterilitzatSenseSexe => 'Esterilitzat/da';

  @override
  String get especieGos => 'Gos';

  @override
  String get especieGat => 'Gat';

  @override
  String get especieAltres => 'Altres';

  @override
  String get edatMenysDunMes => 'Menys d\'un mes';

  @override
  String edatMesos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mesos',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String edatAnys(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n anys',
      one: '1 any',
    );
    return '$_temp0';
  }

  @override
  String edatAnysIMesos(String anys, String mesos) {
    return '$anys i $mesos';
  }

  @override
  String nascutMascle(String data) {
    return 'Nascut el $data';
  }

  @override
  String nascutFemella(String data) {
    return 'Nascuda el $data';
  }

  @override
  String nascutSenseSexe(String data) {
    return 'Nascut/da el $data';
  }

  @override
  String get esborrarMascotaTitol => 'Esborrar mascota';

  @override
  String esborrarMascotaPregunta(String nom) {
    return 'Segur que vols esborrar $nom? No es pot desfer.';
  }

  @override
  String get cancellar => 'Cancel·lar';

  @override
  String get esborrar => 'Esborrar';

  @override
  String get errorEsborrarMascota => 'No s\'ha pogut esborrar la mascota';

  @override
  String get errorCarregarFitxa => 'No s\'ha pogut carregar la fitxa';

  @override
  String get editar => 'Editar';

  @override
  String get historial => 'Historial';

  @override
  String get nouRegistre => 'Nou registre';

  @override
  String get campSexe => 'Sexe';

  @override
  String get sexeMascle => 'Mascle';

  @override
  String get sexeFemella => 'Femella';

  @override
  String get campPes => 'Pes';

  @override
  String get campXip => 'Xip';

  @override
  String get campDataEsterilitzacio => 'Data d\'esterilització';

  @override
  String get tipusVacuna => 'Vacuna';

  @override
  String get tipusDespInterna => 'Desparasitació interna';

  @override
  String get tipusDespExterna => 'Desparasitació externa';

  @override
  String get estatAlDia => 'Al dia';

  @override
  String get estatTocaAviat => 'Toca aviat';

  @override
  String get estatVencut => 'Vençut';

  @override
  String properaDosiData(String data) {
    return 'Propera dosi: $data';
  }

  @override
  String historialDe(String nom) {
    return 'Historial · $nom';
  }

  @override
  String get vacunes => 'Vacunes';

  @override
  String get desparasitacions => 'Desparasitacions';

  @override
  String get afegirRegistre => 'Afegir registre';

  @override
  String get errorCarregarHistorial => 'No s\'ha pogut carregar l\'historial';

  @override
  String get senseVacunes => 'Encara no hi ha vacunes';

  @override
  String get senseDesparasitacions => 'Encara no hi ha desparasitacions';

  @override
  String get tancarSessio => 'Tancar sessió';

  @override
  String get benvingut => 'BENVINGUT/DA';

  @override
  String get benvingutDeNou => 'BENVINGUT/DA DE NOU';

  @override
  String get hola => 'Hola!';

  @override
  String holaNom(String nom) {
    return 'Hola, $nom';
  }

  @override
  String get errorCarregarMascotes => 'No s\'han pogut carregar les mascotes';

  @override
  String get senseMascotesTitol => 'Encara no tens cap mascota';

  @override
  String get senseMascotesText =>
      'Afegeix la primera i comença a portar-ne la cartilla de salut';

  @override
  String get afegeixPrimeraMascota => 'Afegeix la primera mascota';

  @override
  String get afegirMascota => 'Afegir mascota';

  @override
  String get estatTotAlDia => 'Tot al dia';

  @override
  String get tocaPerTriar => 'Toca per triar';

  @override
  String get campDataAplicacio => 'Data d\'aplicació';

  @override
  String get properaDosi => 'Propera dosi';

  @override
  String get errorDesarRegistre => 'No s\'ha pogut desar el registre';

  @override
  String get esborrarRegistreTitol => 'Esborrar registre?';

  @override
  String esborrarRegistrePregunta(String nom) {
    return 'Segur que vols esborrar «$nom»? No es pot desfer.';
  }

  @override
  String get errorEsborrarRegistre => 'No s\'ha pogut esborrar el registre';

  @override
  String get editarRegistre => 'Editar registre';

  @override
  String get esborrarRegistre => 'Esborrar registre';

  @override
  String get campTipus => 'Tipus';

  @override
  String get obligatori => 'Obligatori';

  @override
  String get tipusDespInternaCurt => 'Desp. interna';

  @override
  String get tipusDespExternaCurt => 'Desp. externa';

  @override
  String get campNomProducte => 'Nom del producte o tractament';

  @override
  String get pistaNomProducte => 'ex: Polivalent, NexGard, Milbemax…';

  @override
  String get errorNomProducte => 'Escriu el nom de la vacuna o el producte';

  @override
  String get campProperaDosi => 'Propera dosi prevista';

  @override
  String get recomanat => 'Recomanat';

  @override
  String get formatData => 'DD/MM/AAAA';

  @override
  String get campClinica => 'Veterinari o centre';

  @override
  String get opcional => 'Opcional';

  @override
  String get pistaClinica => 'ex: Clínica veterinària de Flix';

  @override
  String get campNotes => 'Notes i observacions';

  @override
  String get pistaNotes => 'ex: Reaccions lleus, lot de la vacuna…';

  @override
  String get desant => 'Desant…';

  @override
  String get desar => 'Desar';

  @override
  String get campDataNaixement => 'Data de naixement';

  @override
  String get errorDesarMascota => 'No s\'ha pogut desar la mascota';

  @override
  String get novaMascota => 'Nova mascota';

  @override
  String get editarMascota => 'Editar mascota';

  @override
  String get afegirFoto => 'Afegir foto';

  @override
  String get canviarFoto => 'Canviar foto';

  @override
  String get pistaNomMascota => 'ex: Lluna, Thor, Boira…';

  @override
  String get errorNomMascota => 'Escriu el nom de la mascota';

  @override
  String get campEspecie => 'Espècie';

  @override
  String get campRaca => 'Raça';

  @override
  String get pistaRaca => 'ex: Golden Retriever, Comú europeu…';

  @override
  String get campPesKg => 'Pes (kg)';

  @override
  String get pistaPes => 'ex: 4,5';

  @override
  String get errorPes => 'Escriu un pes vàlid en kg';

  @override
  String get campNumXip => 'Número de xip';

  @override
  String get pistaXip => '15 xifres';

  @override
  String get errorXip => 'El xip ha de tenir 15 xifres';

  @override
  String get preguntaEsterilitzacio =>
      'Ha estat intervingut/da quirúrgicament?';

  @override
  String get canviarIdioma => 'Canviar a castellà';

  @override
  String get altreIdioma => 'Castellano';

  @override
  String get altreIdiomaCurt => 'ES';
}
