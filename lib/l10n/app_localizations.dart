import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('es'),
  ];

  /// No description provided for @nomApp.
  ///
  /// In ca, this message translates to:
  /// **'Les meves mascotes'**
  String get nomApp;

  /// No description provided for @errorDesarPerfil.
  ///
  /// In ca, this message translates to:
  /// **'El compte s\'ha creat, però no s\'ha pogut desar el perfil.'**
  String get errorDesarPerfil;

  /// No description provided for @recuperarEscriuCorreu.
  ///
  /// In ca, this message translates to:
  /// **'Escriu el teu correu a dalt i torna a tocar l\'enllaç.'**
  String get recuperarEscriuCorreu;

  /// No description provided for @recuperarEnviat.
  ///
  /// In ca, this message translates to:
  /// **'Si hi ha un compte amb aquest correu, t\'hem enviat un enllaç.'**
  String get recuperarEnviat;

  /// No description provided for @lema.
  ///
  /// In ca, this message translates to:
  /// **'La cartilla de salut digital per a les teves mascotes'**
  String get lema;

  /// No description provided for @carregant.
  ///
  /// In ca, this message translates to:
  /// **'Carregant'**
  String get carregant;

  /// No description provided for @campNom.
  ///
  /// In ca, this message translates to:
  /// **'Nom'**
  String get campNom;

  /// No description provided for @pistaNom.
  ///
  /// In ca, this message translates to:
  /// **'Com et dius?'**
  String get pistaNom;

  /// No description provided for @errorNomBuit.
  ///
  /// In ca, this message translates to:
  /// **'Escriu el teu nom'**
  String get errorNomBuit;

  /// No description provided for @campCorreu.
  ///
  /// In ca, this message translates to:
  /// **'Correu electrònic'**
  String get campCorreu;

  /// No description provided for @pistaCorreu.
  ///
  /// In ca, this message translates to:
  /// **'hola@exemple.cat'**
  String get pistaCorreu;

  /// No description provided for @errorCorreuBuit.
  ///
  /// In ca, this message translates to:
  /// **'Escriu el teu correu'**
  String get errorCorreuBuit;

  /// No description provided for @errorCorreuNoValid.
  ///
  /// In ca, this message translates to:
  /// **'El correu no és vàlid'**
  String get errorCorreuNoValid;

  /// No description provided for @campContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Contrasenya'**
  String get campContrasenya;

  /// No description provided for @pistaContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Escriu la contrasenya'**
  String get pistaContrasenya;

  /// No description provided for @mostrarContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Mostrar la contrasenya'**
  String get mostrarContrasenya;

  /// No description provided for @amagarContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Amagar la contrasenya'**
  String get amagarContrasenya;

  /// No description provided for @errorContrasenyaCurta.
  ///
  /// In ca, this message translates to:
  /// **'Mínim 6 caràcters'**
  String get errorContrasenyaCurta;

  /// No description provided for @campRepetirContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Repeteix la contrasenya'**
  String get campRepetirContrasenya;

  /// No description provided for @pistaRepetirContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Torna a escriure-la'**
  String get pistaRepetirContrasenya;

  /// No description provided for @errorContrasenyesDiferents.
  ///
  /// In ca, this message translates to:
  /// **'Les contrasenyes no coincideixen'**
  String get errorContrasenyesDiferents;

  /// No description provided for @crearCompte.
  ///
  /// In ca, this message translates to:
  /// **'Crear compte'**
  String get crearCompte;

  /// No description provided for @entrar.
  ///
  /// In ca, this message translates to:
  /// **'Entrar'**
  String get entrar;

  /// No description provided for @oblidatContrasenya.
  ///
  /// In ca, this message translates to:
  /// **'Has oblidat la contrasenya?'**
  String get oblidatContrasenya;

  /// No description provided for @protegimDades.
  ///
  /// In ca, this message translates to:
  /// **'Protegim les dades clíniques de les teves mascotes'**
  String get protegimDades;

  /// No description provided for @iniciarSessio.
  ///
  /// In ca, this message translates to:
  /// **'Iniciar sessió'**
  String get iniciarSessio;

  /// No description provided for @authCorreuNoValid.
  ///
  /// In ca, this message translates to:
  /// **'El correu no és vàlid.'**
  String get authCorreuNoValid;

  /// No description provided for @authCredencials.
  ///
  /// In ca, this message translates to:
  /// **'El correu o la contrasenya no són correctes.'**
  String get authCredencials;

  /// No description provided for @authCorreuEnUs.
  ///
  /// In ca, this message translates to:
  /// **'Ja hi ha un compte amb aquest correu.'**
  String get authCorreuEnUs;

  /// No description provided for @authContrasenyaFeble.
  ///
  /// In ca, this message translates to:
  /// **'La contrasenya ha de tenir almenys 6 caràcters.'**
  String get authContrasenyaFeble;

  /// No description provided for @authMassaIntents.
  ///
  /// In ca, this message translates to:
  /// **'Massa intents. Torna-ho a provar d\'aquí a una estona.'**
  String get authMassaIntents;

  /// No description provided for @authSenseConnexio.
  ///
  /// In ca, this message translates to:
  /// **'No hi ha connexió a internet.'**
  String get authSenseConnexio;

  /// No description provided for @authErrorGeneric.
  ///
  /// In ca, this message translates to:
  /// **'Hi ha hagut un error. Torna-ho a provar.'**
  String get authErrorGeneric;

  /// No description provided for @esterilitzatMascle.
  ///
  /// In ca, this message translates to:
  /// **'Esterilitzat'**
  String get esterilitzatMascle;

  /// No description provided for @esterilitzatFemella.
  ///
  /// In ca, this message translates to:
  /// **'Esterilitzada'**
  String get esterilitzatFemella;

  /// No description provided for @esterilitzatSenseSexe.
  ///
  /// In ca, this message translates to:
  /// **'Esterilitzat/da'**
  String get esterilitzatSenseSexe;

  /// No description provided for @especieGos.
  ///
  /// In ca, this message translates to:
  /// **'Gos'**
  String get especieGos;

  /// No description provided for @especieGat.
  ///
  /// In ca, this message translates to:
  /// **'Gat'**
  String get especieGat;

  /// No description provided for @especieAltres.
  ///
  /// In ca, this message translates to:
  /// **'Altres'**
  String get especieAltres;

  /// No description provided for @edatMenysDunMes.
  ///
  /// In ca, this message translates to:
  /// **'Menys d\'un mes'**
  String get edatMenysDunMes;

  /// No description provided for @edatMesos.
  ///
  /// In ca, this message translates to:
  /// **'{n, plural, =1{1 mes} other{{n} mesos}}'**
  String edatMesos(int n);

  /// No description provided for @edatAnys.
  ///
  /// In ca, this message translates to:
  /// **'{n, plural, =1{1 any} other{{n} anys}}'**
  String edatAnys(int n);

  /// No description provided for @edatAnysIMesos.
  ///
  /// In ca, this message translates to:
  /// **'{anys} i {mesos}'**
  String edatAnysIMesos(String anys, String mesos);

  /// No description provided for @nascutMascle.
  ///
  /// In ca, this message translates to:
  /// **'Nascut el {data}'**
  String nascutMascle(String data);

  /// No description provided for @nascutFemella.
  ///
  /// In ca, this message translates to:
  /// **'Nascuda el {data}'**
  String nascutFemella(String data);

  /// No description provided for @nascutSenseSexe.
  ///
  /// In ca, this message translates to:
  /// **'Nascut/da el {data}'**
  String nascutSenseSexe(String data);

  /// No description provided for @esborrarMascotaTitol.
  ///
  /// In ca, this message translates to:
  /// **'Esborrar mascota'**
  String get esborrarMascotaTitol;

  /// No description provided for @esborrarMascotaPregunta.
  ///
  /// In ca, this message translates to:
  /// **'Segur que vols esborrar {nom}? No es pot desfer.'**
  String esborrarMascotaPregunta(String nom);

  /// No description provided for @cancellar.
  ///
  /// In ca, this message translates to:
  /// **'Cancel·lar'**
  String get cancellar;

  /// No description provided for @esborrar.
  ///
  /// In ca, this message translates to:
  /// **'Esborrar'**
  String get esborrar;

  /// No description provided for @errorEsborrarMascota.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut esborrar la mascota'**
  String get errorEsborrarMascota;

  /// No description provided for @errorCarregarFitxa.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut carregar la fitxa'**
  String get errorCarregarFitxa;

  /// No description provided for @editar.
  ///
  /// In ca, this message translates to:
  /// **'Editar'**
  String get editar;

  /// No description provided for @historial.
  ///
  /// In ca, this message translates to:
  /// **'Historial'**
  String get historial;

  /// No description provided for @nouRegistre.
  ///
  /// In ca, this message translates to:
  /// **'Nou registre'**
  String get nouRegistre;

  /// No description provided for @campSexe.
  ///
  /// In ca, this message translates to:
  /// **'Sexe'**
  String get campSexe;

  /// No description provided for @sexeMascle.
  ///
  /// In ca, this message translates to:
  /// **'Mascle'**
  String get sexeMascle;

  /// No description provided for @sexeFemella.
  ///
  /// In ca, this message translates to:
  /// **'Femella'**
  String get sexeFemella;

  /// No description provided for @campPes.
  ///
  /// In ca, this message translates to:
  /// **'Pes'**
  String get campPes;

  /// No description provided for @campXip.
  ///
  /// In ca, this message translates to:
  /// **'Xip'**
  String get campXip;

  /// No description provided for @campDataEsterilitzacio.
  ///
  /// In ca, this message translates to:
  /// **'Data d\'esterilització'**
  String get campDataEsterilitzacio;

  /// No description provided for @tipusVacuna.
  ///
  /// In ca, this message translates to:
  /// **'Vacuna'**
  String get tipusVacuna;

  /// No description provided for @tipusDespInterna.
  ///
  /// In ca, this message translates to:
  /// **'Desparasitació interna'**
  String get tipusDespInterna;

  /// No description provided for @tipusDespExterna.
  ///
  /// In ca, this message translates to:
  /// **'Desparasitació externa'**
  String get tipusDespExterna;

  /// No description provided for @estatAlDia.
  ///
  /// In ca, this message translates to:
  /// **'Al dia'**
  String get estatAlDia;

  /// No description provided for @estatTocaAviat.
  ///
  /// In ca, this message translates to:
  /// **'Toca aviat'**
  String get estatTocaAviat;

  /// No description provided for @estatVencut.
  ///
  /// In ca, this message translates to:
  /// **'Vençut'**
  String get estatVencut;

  /// No description provided for @properaDosiData.
  ///
  /// In ca, this message translates to:
  /// **'Propera dosi: {data}'**
  String properaDosiData(String data);

  /// No description provided for @historialDe.
  ///
  /// In ca, this message translates to:
  /// **'Historial · {nom}'**
  String historialDe(String nom);

  /// No description provided for @vacunes.
  ///
  /// In ca, this message translates to:
  /// **'Vacunes'**
  String get vacunes;

  /// No description provided for @desparasitacions.
  ///
  /// In ca, this message translates to:
  /// **'Desparasitacions'**
  String get desparasitacions;

  /// No description provided for @afegirRegistre.
  ///
  /// In ca, this message translates to:
  /// **'Afegir registre'**
  String get afegirRegistre;

  /// No description provided for @errorCarregarHistorial.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut carregar l\'historial'**
  String get errorCarregarHistorial;

  /// No description provided for @senseVacunes.
  ///
  /// In ca, this message translates to:
  /// **'Encara no hi ha vacunes'**
  String get senseVacunes;

  /// No description provided for @senseDesparasitacions.
  ///
  /// In ca, this message translates to:
  /// **'Encara no hi ha desparasitacions'**
  String get senseDesparasitacions;

  /// No description provided for @tancarSessio.
  ///
  /// In ca, this message translates to:
  /// **'Tancar sessió'**
  String get tancarSessio;

  /// No description provided for @benvingut.
  ///
  /// In ca, this message translates to:
  /// **'BENVINGUT/DA'**
  String get benvingut;

  /// No description provided for @benvingutDeNou.
  ///
  /// In ca, this message translates to:
  /// **'BENVINGUT/DA DE NOU'**
  String get benvingutDeNou;

  /// No description provided for @hola.
  ///
  /// In ca, this message translates to:
  /// **'Hola!'**
  String get hola;

  /// No description provided for @holaNom.
  ///
  /// In ca, this message translates to:
  /// **'Hola, {nom}'**
  String holaNom(String nom);

  /// No description provided for @errorCarregarMascotes.
  ///
  /// In ca, this message translates to:
  /// **'No s\'han pogut carregar les mascotes'**
  String get errorCarregarMascotes;

  /// No description provided for @senseMascotesTitol.
  ///
  /// In ca, this message translates to:
  /// **'Encara no tens cap mascota'**
  String get senseMascotesTitol;

  /// No description provided for @senseMascotesText.
  ///
  /// In ca, this message translates to:
  /// **'Afegeix la primera i comença a portar-ne la cartilla de salut'**
  String get senseMascotesText;

  /// No description provided for @afegeixPrimeraMascota.
  ///
  /// In ca, this message translates to:
  /// **'Afegeix la primera mascota'**
  String get afegeixPrimeraMascota;

  /// No description provided for @afegirMascota.
  ///
  /// In ca, this message translates to:
  /// **'Afegir mascota'**
  String get afegirMascota;

  /// No description provided for @estatTotAlDia.
  ///
  /// In ca, this message translates to:
  /// **'Tot al dia'**
  String get estatTotAlDia;

  /// No description provided for @tocaPerTriar.
  ///
  /// In ca, this message translates to:
  /// **'Toca per triar'**
  String get tocaPerTriar;

  /// No description provided for @campDataAplicacio.
  ///
  /// In ca, this message translates to:
  /// **'Data d\'aplicació'**
  String get campDataAplicacio;

  /// No description provided for @properaDosi.
  ///
  /// In ca, this message translates to:
  /// **'Propera dosi'**
  String get properaDosi;

  /// No description provided for @errorDesarRegistre.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut desar el registre'**
  String get errorDesarRegistre;

  /// No description provided for @esborrarRegistreTitol.
  ///
  /// In ca, this message translates to:
  /// **'Esborrar registre?'**
  String get esborrarRegistreTitol;

  /// No description provided for @esborrarRegistrePregunta.
  ///
  /// In ca, this message translates to:
  /// **'Segur que vols esborrar «{nom}»? No es pot desfer.'**
  String esborrarRegistrePregunta(String nom);

  /// No description provided for @errorEsborrarRegistre.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut esborrar el registre'**
  String get errorEsborrarRegistre;

  /// No description provided for @editarRegistre.
  ///
  /// In ca, this message translates to:
  /// **'Editar registre'**
  String get editarRegistre;

  /// No description provided for @esborrarRegistre.
  ///
  /// In ca, this message translates to:
  /// **'Esborrar registre'**
  String get esborrarRegistre;

  /// No description provided for @campTipus.
  ///
  /// In ca, this message translates to:
  /// **'Tipus'**
  String get campTipus;

  /// No description provided for @obligatori.
  ///
  /// In ca, this message translates to:
  /// **'Obligatori'**
  String get obligatori;

  /// No description provided for @tipusDespInternaCurt.
  ///
  /// In ca, this message translates to:
  /// **'Desp. interna'**
  String get tipusDespInternaCurt;

  /// No description provided for @tipusDespExternaCurt.
  ///
  /// In ca, this message translates to:
  /// **'Desp. externa'**
  String get tipusDespExternaCurt;

  /// No description provided for @campNomProducte.
  ///
  /// In ca, this message translates to:
  /// **'Nom del producte o tractament'**
  String get campNomProducte;

  /// No description provided for @pistaNomProducte.
  ///
  /// In ca, this message translates to:
  /// **'ex: Polivalent, NexGard, Milbemax…'**
  String get pistaNomProducte;

  /// No description provided for @errorNomProducte.
  ///
  /// In ca, this message translates to:
  /// **'Escriu el nom de la vacuna o el producte'**
  String get errorNomProducte;

  /// No description provided for @campProperaDosi.
  ///
  /// In ca, this message translates to:
  /// **'Propera dosi prevista'**
  String get campProperaDosi;

  /// No description provided for @recomanat.
  ///
  /// In ca, this message translates to:
  /// **'Recomanat'**
  String get recomanat;

  /// No description provided for @formatData.
  ///
  /// In ca, this message translates to:
  /// **'DD/MM/AAAA'**
  String get formatData;

  /// No description provided for @campClinica.
  ///
  /// In ca, this message translates to:
  /// **'Veterinari o centre'**
  String get campClinica;

  /// No description provided for @opcional.
  ///
  /// In ca, this message translates to:
  /// **'Opcional'**
  String get opcional;

  /// No description provided for @pistaClinica.
  ///
  /// In ca, this message translates to:
  /// **'ex: Clínica veterinària de Flix'**
  String get pistaClinica;

  /// No description provided for @campNotes.
  ///
  /// In ca, this message translates to:
  /// **'Notes i observacions'**
  String get campNotes;

  /// No description provided for @pistaNotes.
  ///
  /// In ca, this message translates to:
  /// **'ex: Reaccions lleus, lot de la vacuna…'**
  String get pistaNotes;

  /// No description provided for @desant.
  ///
  /// In ca, this message translates to:
  /// **'Desant…'**
  String get desant;

  /// No description provided for @desar.
  ///
  /// In ca, this message translates to:
  /// **'Desar'**
  String get desar;

  /// No description provided for @campDataNaixement.
  ///
  /// In ca, this message translates to:
  /// **'Data de naixement'**
  String get campDataNaixement;

  /// No description provided for @errorDesarMascota.
  ///
  /// In ca, this message translates to:
  /// **'No s\'ha pogut desar la mascota'**
  String get errorDesarMascota;

  /// No description provided for @novaMascota.
  ///
  /// In ca, this message translates to:
  /// **'Nova mascota'**
  String get novaMascota;

  /// No description provided for @editarMascota.
  ///
  /// In ca, this message translates to:
  /// **'Editar mascota'**
  String get editarMascota;

  /// No description provided for @afegirFoto.
  ///
  /// In ca, this message translates to:
  /// **'Afegir foto'**
  String get afegirFoto;

  /// No description provided for @canviarFoto.
  ///
  /// In ca, this message translates to:
  /// **'Canviar foto'**
  String get canviarFoto;

  /// No description provided for @pistaNomMascota.
  ///
  /// In ca, this message translates to:
  /// **'ex: Lluna, Thor, Boira…'**
  String get pistaNomMascota;

  /// No description provided for @errorNomMascota.
  ///
  /// In ca, this message translates to:
  /// **'Escriu el nom de la mascota'**
  String get errorNomMascota;

  /// No description provided for @campEspecie.
  ///
  /// In ca, this message translates to:
  /// **'Espècie'**
  String get campEspecie;

  /// No description provided for @campRaca.
  ///
  /// In ca, this message translates to:
  /// **'Raça'**
  String get campRaca;

  /// No description provided for @pistaRaca.
  ///
  /// In ca, this message translates to:
  /// **'ex: Golden Retriever, Comú europeu…'**
  String get pistaRaca;

  /// No description provided for @campPesKg.
  ///
  /// In ca, this message translates to:
  /// **'Pes (kg)'**
  String get campPesKg;

  /// No description provided for @pistaPes.
  ///
  /// In ca, this message translates to:
  /// **'ex: 4,5'**
  String get pistaPes;

  /// No description provided for @errorPes.
  ///
  /// In ca, this message translates to:
  /// **'Escriu un pes vàlid en kg'**
  String get errorPes;

  /// No description provided for @campNumXip.
  ///
  /// In ca, this message translates to:
  /// **'Número de xip'**
  String get campNumXip;

  /// No description provided for @pistaXip.
  ///
  /// In ca, this message translates to:
  /// **'15 xifres'**
  String get pistaXip;

  /// No description provided for @errorXip.
  ///
  /// In ca, this message translates to:
  /// **'El xip ha de tenir 15 xifres'**
  String get errorXip;

  /// No description provided for @preguntaEsterilitzacio.
  ///
  /// In ca, this message translates to:
  /// **'Ha estat intervingut/da quirúrgicament?'**
  String get preguntaEsterilitzacio;

  /// No description provided for @canviarIdioma.
  ///
  /// In ca, this message translates to:
  /// **'Canviar a castellà'**
  String get canviarIdioma;

  /// No description provided for @altreIdioma.
  ///
  /// In ca, this message translates to:
  /// **'Castellano'**
  String get altreIdioma;

  /// No description provided for @altreIdiomaCurt.
  ///
  /// In ca, this message translates to:
  /// **'ES'**
  String get altreIdiomaCurt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
