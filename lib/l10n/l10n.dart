import 'package:flutter/widgets.dart';
import 'package:small_test/l10n/gen/app_localizations.dart';

export 'package:small_test/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
