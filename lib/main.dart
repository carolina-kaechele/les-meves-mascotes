import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'l10n/l10n.dart';
import 'models/idioma.dart';
import 'screens/inici_screen.dart';
import 'screens/inici_sessio_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';
import 'services/mascota_service.dart';
import 'services/registre_service.dart';
import 'services/usuari_service.dart';
import 'styles/app_styles.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const LesMevesMascotesApp());
}

class LesMevesMascotesApp extends StatelessWidget {
  const LesMevesMascotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provider: els serveis es creen una sola vegada aquí i qualsevol
    // pantalla els obté amb context.read<...>() (patró repositori, 10B)
    return MultiProvider(
      providers: [
        Provider(create: (_) => AuthService()),
        Provider(create: (_) => UsuariService()),
        Provider(create: (_) => MascotaService()),
        Provider(create: (_) => RegistreService()),
        // Estat que canvia: l'idioma triat
        ChangeNotifierProvider(create: (_) => Idioma()),
      ],
      child: Consumer<Idioma>(
        builder: (context, idioma, _) => MaterialApp(
          // Internacionalització: català i castellà (fitxers .arb a lib/l10n).
          // Per defecte català; es canvia amb el botó d'idioma (Idioma).
          onGenerateTitle: (context) => context.l.nomApp,
          debugShowCheckedModeBanner: false,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          locale: idioma.locale,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppStyles.primary,
              primary: AppStyles.primary,
            ),
            scaffoldBackgroundColor: AppStyles.fons,
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppStyles.radius),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppStyles.radius),
                borderSide: const BorderSide(
                  color: AppStyles.primary,
                  width: 1.5,
                ),
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
            ),
            fontFamily: AppStyles.fontText,
            textTheme: const TextTheme(
              displayLarge: AppStyles.titol,
              displayMedium: AppStyles.titol,
              displaySmall: AppStyles.titol,
              headlineLarge: AppStyles.titol,
              headlineMedium: AppStyles.titol,
              headlineSmall: AppStyles.titol,
              titleLarge: AppStyles.titol,
              labelLarge: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          home: const PortaSessio(),
        ),
      ),
    );
  }
}

// A00 · Porta de sessió: decideix si es mostra l'A01 o l'A02
class PortaSessio extends StatefulWidget {
  const PortaSessio({super.key});

  @override
  State<PortaSessio> createState() => _PortaSessioState();
}

class _PortaSessioState extends State<PortaSessio> {
  late final Stream<User?> _sessio;
  bool _esperaMinima = true;
  bool _precarregaFeta = false;

  @override
  void initState() {
    super.initState();
    _sessio = context.read<AuthService>().canvisSessio;
  }

  // Carrega el logo abans de comptar el temps del splash; si no, a la web
  // es veia la targeta buida. precacheImage necessita el context complet,
  // per això va aquí i no a initState.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precarregaFeta) return;
    _precarregaFeta = true;
    precacheImage(const AssetImage('assets/images/logo.png'), context).then((
      _,
    ) {
      Future.delayed(const Duration(milliseconds: 2000), () {
        if (mounted) setState(() => _esperaMinima = false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _sessio,
      builder: (context, snapshot) {
        // Mentre Firebase comprova si hi ha sessió guardada
        if (_esperaMinima ||
            snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }
        // Hi ha usuari → A02 Inici
        if (snapshot.hasData) {
          return const IniciScreen();
        }
        return const IniciSessioScreen();
      },
    );
  }
}
