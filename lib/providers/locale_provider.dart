import 'package:flutter/material.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('es');

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (!L10n.supportedLocales.contains(locale)) return;
    _locale = locale;
    notifyListeners();
  }

  void clearLocale() {
    _locale = const Locale('es');
    notifyListeners();
  }
}

class L10n {
  static final supportedLocales = [
    const Locale('es'),
    const Locale('en'),
    const Locale('fr'),
    const Locale('pt'),
    const Locale('ja'),
    const Locale('de'),
    const Locale('it'),
    const Locale('nl'),
  ];
}
