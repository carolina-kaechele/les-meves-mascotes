import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

// Drecera per als textos traduïts: context.l.nomApp en lloc de
// AppLocalizations.of(context).nomApp
extension L10n on BuildContext {
  AppLocalizations get l => AppLocalizations.of(this);
}
