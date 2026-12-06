import 'package:flutter/material.dart';

// Idioma de l'app (estat global amb Provider + ChangeNotifier).
// Per defecte català; el botó d'idioma de l'A01 i l'A02 canvia al castellà
// i torna. Quan canvia, avisa (notifyListeners) i tota l'app es redibuixa.
class Idioma extends ChangeNotifier {
  Locale _locale = const Locale('ca');

  Locale get locale => _locale;

  void alternar() {
    _locale = _locale.languageCode == 'ca'
        ? const Locale('es')
        : const Locale('ca');
    notifyListeners();
  }
}
